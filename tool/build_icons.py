#!/usr/bin/env python3
"""
Flutter Islamic Icons — Reproducible SVG -> TrueType Font & Dart Code Generator.

Reads:
  - tool/icons_manifest.json
  - assets/svg/regular/<id>.svg
  - assets/svg/solid/<id>.svg

Produces:
  - assets/fonts/IslamicIcons.ttf
  - lib/src/flutter_islamic_icons_data.dart
  - lib/src/islamic_icons_catalog.dart

Requirements:
  pip install fonttools skia-pathops svgelements pillow
"""

from __future__ import annotations

import argparse
import io
import json
import os
import re
import shutil
import sys
import xml.etree.ElementTree as ET
from pathlib import Path
from typing import Dict, List, Tuple

import pathops
from fontTools.fontBuilder import FontBuilder
from fontTools.pens.cu2quPen import Cu2QuPen
from fontTools.pens.ttGlyphPen import TTGlyphPen
from fontTools.svgLib.path import SVGPath
from fontTools.ttLib import TTFont

REPO_ROOT = Path(__file__).resolve().parent.parent
MANIFEST_PATH = REPO_ROOT / "tool" / "icons_manifest.json"
SVG_REGULAR_DIR = REPO_ROOT / "assets" / "svg" / "regular"
SVG_SOLID_DIR = REPO_ROOT / "assets" / "svg" / "solid"
OUTPUT_TTF = REPO_ROOT / "assets" / "fonts" / "IslamicIcons.ttf"
OUTPUT_ICONS_DART = REPO_ROOT / "lib" / "src" / "flutter_islamic_icons_data.dart"
OUTPUT_CATALOG_DART = REPO_ROOT / "lib" / "src" / "islamic_icons_catalog.dart"
DOCS_DIR = REPO_ROOT / "docs"
DOCS_FONT = DOCS_DIR / "fonts" / "IslamicIcons.ttf"
DOCS_DATA_JS = DOCS_DIR / "icons-data.js"

UNITS_PER_EM = 1024
VIEWBOX_SIZE = 24.0
FONT_FAMILY = "IslamicIcons"
FONT_PACKAGE = "flutter_islamic_icons"
FONT_VERSION = "2.0.0"

CATEGORY_ENUM_ORDER = [
    ("sacredPlaces", "Sacred Places & Architecture"),
    ("prayerAndWorship", "Prayer & Worship"),
    ("prayerTimes", "Prayer Times & Astronomy"),
    ("quranAndKnowledge", "Quran & Knowledge"),
    ("dhikrAndTasbih", "Dhikr & Tasbih"),
    ("ramadanAndEid", "Ramadan & Eid"),
    ("charityAndHalal", "Charity, Zakat & Halal"),
    ("hajjAndUmrah", "Hajj & Umrah"),
    ("peopleAndCommunity", "People & Community"),
    ("symbolsAndCalligraphy", "Calligraphy & Symbols"),
    ("qurbanAndNature", "Qurban & Nature"),
]


def parse_viewbox(svg_path: Path) -> Tuple[float, float, float, float]:
    tree = ET.parse(svg_path)
    root = tree.getroot()
    vb = root.attrib.get("viewBox", "0 0 24 24").replace(",", " ").split()
    if len(vb) != 4:
        raise ValueError(f"{svg_path}: invalid viewBox '{root.attrib.get('viewBox')}'")
    return tuple(float(v) for v in vb)  # type: ignore[return-value]


def svg_to_pathops(svg_path: Path) -> pathops.Path:
    """Parse an SVG (filled vector outlines) into a simplified TrueType-space pathops.Path."""
    vx, vy, vw, vh = parse_viewbox(svg_path)
    if abs(vw - vh) > 1e-3:
        raise ValueError(f"{svg_path}: viewBox must be square, got {vw}x{vh}")

    svg_doc = SVGPath(str(svg_path))
    p = pathops.Path()
    svg_doc.draw(p.getPen())

    # Transform SVG Y-down [vx..vx+vw, vy..vy+vh] -> TrueType Y-up [0..UPM, 0..UPM]
    scale = UNITS_PER_EM / vw
    p = p.transform(scale, 0, 0, -scale, -vx * scale, (vy + vh) * scale)

    # Simplify contours and enforce TrueType winding (outer clockwise, inner counter-clockwise)
    p = pathops.simplify(p, fix_winding=True, clockwise=True)
    return p


def build_notdef_glyph():
    pen = TTGlyphPen(None)
    # Standard clean hollow rectangle for .notdef
    pen.moveTo((64, 64))
    pen.lineTo((64, 960))
    pen.lineTo((576, 960))
    pen.lineTo((576, 64))
    pen.closePath()
    pen.moveTo((128, 128))
    pen.lineTo((512, 128))
    pen.lineTo((512, 896))
    pen.lineTo((128, 896))
    pen.closePath()
    return pen.glyph()


def pathops_to_ttglyph(p: pathops.Path):
    tt_pen = TTGlyphPen(None)
    cu2qu_pen = Cu2QuPen(tt_pen, max_err=1.5, reverse_direction=False)
    p.draw(cu2qu_pen)
    glyph = tt_pen.glyph()
    return glyph


def validate_manifest(manifest: List[dict]) -> None:
    seen_ids = set()
    seen_dart_names = set()
    seen_codepoints = set()
    valid_categories = {c[0] for c in CATEGORY_ENUM_ORDER}

    for entry in manifest:
        icon_id = entry["id"]
        reg_name = entry["dartName"]
        sol_name = entry["solidDartName"]
        reg_cp = int(entry["codePoint"], 16) if isinstance(entry["codePoint"], str) else int(entry["codePoint"])
        sol_cp = int(entry["solidCodePoint"], 16) if isinstance(entry["solidCodePoint"], str) else int(entry["solidCodePoint"])
        cat = entry["category"]

        if icon_id in seen_ids:
            raise ValueError(f"Duplicate id: {icon_id}")
        seen_ids.add(icon_id)

        if cat not in valid_categories:
            raise ValueError(f"Invalid category '{cat}' for {icon_id}")

        for name in (reg_name, sol_name):
            if name in seen_dart_names:
                raise ValueError(f"Duplicate dartName: {name}")
            seen_dart_names.add(name)

        for cp in (reg_cp, sol_cp):
            if cp in seen_codepoints:
                raise ValueError(f"Duplicate codePoint: 0x{cp:04x}")
            if not (0xE000 <= cp <= 0xF8FF):
                raise ValueError(f"CodePoint 0x{cp:04x} outside BMP Private Use Area")
            seen_codepoints.add(cp)

        reg_svg = SVG_REGULAR_DIR / f"{icon_id}.svg"
        sol_svg = SVG_SOLID_DIR / f"{icon_id}.svg"
        if not reg_svg.exists():
            raise FileNotFoundError(f"Missing regular SVG: {reg_svg}")
        if not sol_svg.exists():
            raise FileNotFoundError(f"Missing solid SVG: {sol_svg}")


def build_ttf(manifest: List[dict]) -> Dict[int, str]:
    glyph_order = [".notdef"]
    glyf_table = {".notdef": build_notdef_glyph()}
    hmtx_table = {".notdef": (640, 64)}
    cmap_table: Dict[int, str] = {}

    entries_to_compile: List[Tuple[str, int, Path]] = []
    for entry in manifest:
        icon_id = entry["id"]
        reg_cp = int(entry["codePoint"], 16) if isinstance(entry["codePoint"], str) else int(entry["codePoint"])
        sol_cp = int(entry["solidCodePoint"], 16) if isinstance(entry["solidCodePoint"], str) else int(entry["solidCodePoint"])
        entries_to_compile.append((entry["dartName"], reg_cp, SVG_REGULAR_DIR / f"{icon_id}.svg"))
        entries_to_compile.append((entry["solidDartName"], sol_cp, SVG_SOLID_DIR / f"{icon_id}.svg"))

    # Sort glyph order cleanly by codepoint for deterministic binary output
    entries_to_compile.sort(key=lambda item: item[1])

    for glyph_name, cp, svg_path in entries_to_compile:
        p = svg_to_pathops(svg_path)
        bounds = p.bounds
        if bounds is None or abs(p.area) < 10.0:
            raise ValueError(f"Empty or degenerate SVG glyph: {svg_path}")

        x1, y1, x2, y2 = bounds
        if x1 < -2 or y1 < -2 or x2 > UNITS_PER_EM + 2 or y2 > UNITS_PER_EM + 2:
            raise ValueError(
                f"Glyph {glyph_name} ({svg_path.name}) exceeds em square: "
                f"({x1:.1f}, {y1:.1f}, {x2:.1f}, {y2:.1f})"
            )

        glyph = pathops_to_ttglyph(p)
        glyph.recalcBounds(glyf_table)
        if glyph.numberOfContours < 1:
            raise ValueError(f"Glyph {glyph_name} produced 0 contours")

        glyph_order.append(glyph_name)
        glyf_table[glyph_name] = glyph
        lsb = max(0, int(round(glyph.xMin)))
        hmtx_table[glyph_name] = (UNITS_PER_EM, lsb)
        cmap_table[cp] = glyph_name

    fb = FontBuilder(UNITS_PER_EM, isTTF=True)
    fb.setupGlyphOrder(glyph_order)
    fb.setupCharacterMap(cmap_table)
    fb.setupGlyf(glyf_table)
    fb.setupHorizontalMetrics(hmtx_table)
    fb.setupHorizontalHeader(ascent=UNITS_PER_EM, descent=0, lineGap=0)
    fb.setupNameTable(
        {
            "copyright": "Copyright (c) Flutter Islamic Icons Contributors. BSD-2-Clause License.",
            "familyName": FONT_FAMILY,
            "styleName": "Regular",
            "uniqueFontIdentifier": f"{FONT_FAMILY} {FONT_VERSION}",
            "fullName": FONT_FAMILY,
            "version": f"Version {FONT_VERSION}",
            "psName": FONT_FAMILY,
        }
    )
    fb.setupOS2(
        version=4,
        sTypoAscender=UNITS_PER_EM,
        sTypoDescender=0,
        sTypoLineGap=0,
        usWinAscent=UNITS_PER_EM,
        usWinDescent=0,
        sxHeight=512,
        sCapHeight=768,
        achVendID="FLII",
        fsSelection=0x00C0,  # REGULAR | USE_TYPO_METRICS
        usWeightClass=400,
        usWidthClass=5,
    )
    fb.setupPost(formatType=2.0)
    fb.setupMaxp()
    fb.setupHead(
        unitsPerEm=UNITS_PER_EM,
        fontRevision=2.0,
        created=3786825600,  # deterministic timestamp (2024-01-01)
        modified=3881520000,  # deterministic timestamp (2027-01-01)
    )

    OUTPUT_TTF.parent.mkdir(parents=True, exist_ok=True)
    fb.save(str(OUTPUT_TTF))

    # Verification pass: reload TTF and ensure zero parsing warnings & exact glyph parity
    verify_font(OUTPUT_TTF, cmap_table)
    return cmap_table


def verify_font(ttf_path: Path, expected_cmap: Dict[int, str]) -> None:
    font = TTFont(str(ttf_path))
    if font["head"].unitsPerEm != UNITS_PER_EM:
        raise AssertionError(
            f"unitsPerEm={font['head'].unitsPerEm} != {UNITS_PER_EM}"
        )
    cmap = font.getBestCmap()
    if len(cmap) != len(expected_cmap):
        raise AssertionError(f"Expected {len(expected_cmap)} glyphs in cmap, got {len(cmap)}")
    for cp, expected_name in expected_cmap.items():
        if cmap.get(cp) != expected_name:
            raise AssertionError(f"CodePoint 0x{cp:04x} mismatch: {cmap.get(cp)} != {expected_name}")
        adv, lsb = font["hmtx"][expected_name]
        if adv != UNITS_PER_EM:
            raise AssertionError(f"Glyph {expected_name} advanceWidth={adv} != {UNITS_PER_EM}")
        g = font["glyf"][expected_name]
        g.recalcBounds(font["glyf"])
        if g.numberOfContours < 1:
            raise AssertionError(f"Glyph {expected_name} has 0 contours in compiled TTF")
    font.close()


def escape_dart_str(s: str) -> str:
    return s.replace("\\", "\\\\").replace("'", "\\'").replace("$", "\\$")


def generate_dart_files(manifest: List[dict]) -> None:
    total_icons = len(manifest) * 2
    total_concepts = len(manifest)

    # 1. Generate lib/src/flutter_islamic_icons_data.dart
    lines: List[str] = [
        "// GENERATED CODE - DO NOT MODIFY BY HAND.",
        "// Run `python tool/build_icons.py` to regenerate from `assets/svg/`.",
        "",
        "import 'package:flutter/widgets.dart';",
        "",
        "/// A comprehensive collection of $TOTAL_ICONS Islamic icons ($TOTAL_CONCEPTS concepts",
        "/// available in both Regular outline and Solid filled styles).",
        "///",
        "/// All icons are defined as `static const IconData` constants so Flutter's",
        "/// `--tree-shake-icons` build optimization removes unused glyphs automatically.",
        "///",
        "/// ```dart",
        "/// const Icon(FlutterIslamicIcons.mosque);",
        "/// const Icon(FlutterIslamicIcons.solidMosque);",
        "/// ```",
        "abstract final class FlutterIslamicIcons {",
        "  /// Font family name registered in `pubspec.yaml`.",
        f"  static const String fontFamily = '{FONT_FAMILY}';",
        "",
        "  /// Package name containing the `IslamicIcons` font asset.",
        f"  static const String fontPackage = '{FONT_PACKAGE}';",
        "",
        f"  /// Total number of icons available in [FlutterIslamicIcons].",
        f"  static const int iconCount = {total_icons};",
        "",
    ]
    lines[5] = f"/// A comprehensive collection of {total_icons} Islamic icons ({total_concepts} concepts"

    # Group nicely by category in generated class for clean dartdoc readability
    by_cat: Dict[str, List[dict]] = {c[0]: [] for c in CATEGORY_ENUM_ORDER}
    for entry in manifest:
        by_cat[entry["category"]].append(entry)

    for cat_key, cat_label in CATEGORY_ENUM_ORDER:
        items = by_cat[cat_key]
        if not items:
            continue
        lines.append(f"  // ---------------------------------------------------------------------------")
        lines.append(f"  // {cat_label}")
        lines.append(f"  // ---------------------------------------------------------------------------")
        lines.append("")
        for entry in items:
            reg_name = entry["dartName"]
            sol_name = entry["solidDartName"]
            reg_cp = int(entry["codePoint"], 16) if isinstance(entry["codePoint"], str) else int(entry["codePoint"])
            sol_cp = int(entry["solidCodePoint"], 16) if isinstance(entry["solidCodePoint"], str) else int(entry["solidCodePoint"])
            label = entry["label"]
            desc = entry.get("description", f"{label} icon.")

            lines.append(f"  /// {label} (regular outline). {desc}")
            lines.append(f"  ///")
            lines.append(f"  /// See also [{sol_name}] for the solid filled variant.")
            lines.append(f"  static const IconData {reg_name} = IconData(")
            lines.append(f"    0x{reg_cp:04x},")
            lines.append(f"    fontFamily: fontFamily,")
            lines.append(f"    fontPackage: fontPackage,")
            lines.append(f"  );")
            lines.append("")

            lines.append(f"  /// {label} (solid filled). {desc}")
            lines.append(f"  ///")
            lines.append(f"  /// See also [{reg_name}] for the regular outline variant.")
            lines.append(f"  static const IconData {sol_name} = IconData(")
            lines.append(f"    0x{sol_cp:04x},")
            lines.append(f"    fontFamily: fontFamily,")
            lines.append(f"    fontPackage: fontPackage,")
            lines.append(f"  );")
            lines.append("")

    lines.append("}")
    lines.append("")

    OUTPUT_ICONS_DART.parent.mkdir(parents=True, exist_ok=True)
    OUTPUT_ICONS_DART.write_text("\n".join(lines), encoding="utf-8")

    # 2. Generate lib/src/islamic_icons_catalog.dart
    cat_lines: List[str] = [
        "// GENERATED CODE - DO NOT MODIFY BY HAND.",
        "// Run `python tool/build_icons.py` to regenerate from `assets/svg/`.",
        "",
        "import 'package:flutter/widgets.dart';",
        "",
        "import 'flutter_islamic_icons_data.dart';",
        "",
        "/// Visual weight style of an icon in [FlutterIslamicIcons].",
        "enum IslamicIconStyle {",
        "  /// Regular outline icon style.",
        "  regular,",
        "",
        "  /// Solid filled icon style.",
        "  solid,",
        "}",
        "",
        "/// Semantic categories grouping the icons in [FlutterIslamicIcons].",
        "enum IslamicIconCategory {",
    ]

    for idx, (cat_key, cat_label) in enumerate(CATEGORY_ENUM_ORDER):
        sep = ";" if idx == len(CATEGORY_ENUM_ORDER) - 1 else ","
        cat_lines.append(f"  /// {cat_label}.")
        cat_lines.append(f"  {cat_key}('{escape_dart_str(cat_label)}'){sep}")
        if idx != len(CATEGORY_ENUM_ORDER) - 1:
            cat_lines.append("")

    cat_lines.extend(
        [
            "",
            "  /// Creates a category with its human-readable [displayName].",
            "  const IslamicIconCategory(this.displayName);",
            "",
            "  /// Human-readable display title for this category.",
            "  final String displayName;",
            "}",
            "",
            "/// Metadata describing a paired Islamic icon concept (Regular + Solid).",
            "class IslamicIconEntry {",
            "  /// Creates an [IslamicIconEntry].",
            "  const IslamicIconEntry({",
            "    required this.id,",
            "    required this.label,",
            "    required this.description,",
            "    required this.category,",
            "    required this.regularName,",
            "    required this.solidName,",
            "    required this.regular,",
            "    required this.solid,",
            "    required this.keywords,",
            "  });",
            "",
            "  /// Stable snake_case identifier matching the SVG file name.",
            "  final String id;",
            "",
            "  /// Human-readable display label.",
            "  final String label;",
            "",
            "  /// Short description of the icon meaning.",
            "  final String description;",
            "",
            "  /// Category this icon belongs to.",
            "  final IslamicIconCategory category;",
            "",
            "  /// Dart getter name on [FlutterIslamicIcons] for the regular icon.",
            "  final String regularName;",
            "",
            "  /// Dart getter name on [FlutterIslamicIcons] for the solid icon.",
            "  final String solidName;",
            "",
            "  /// Regular outline [IconData].",
            "  final IconData regular;",
            "",
            "  /// Solid filled [IconData].",
            "  final IconData solid;",
            "",
            "  /// Search keywords (English, Arabic transliteration, and Turkish).",
            "  final List<String> keywords;",
            "",
            "  /// Returns either [regular] or [solid] according to [style].",
            "  IconData byStyle(IslamicIconStyle style) =>",
            "      style == IslamicIconStyle.solid ? solid : regular;",
            "",
            "  /// Returns whether this entry matches a case-insensitive search [query].",
            "  bool matchesQuery(String query) {",
            "    final normalized = query.trim().toLowerCase();",
            "    if (normalized.isEmpty) return true;",
            "    if (label.toLowerCase().contains(normalized)) return true;",
            "    if (id.contains(normalized)) return true;",
            "    if (regularName.toLowerCase().contains(normalized)) return true;",
            "    if (solidName.toLowerCase().contains(normalized)) return true;",
            "    if (description.toLowerCase().contains(normalized)) return true;",
            "    if (category.displayName.toLowerCase().contains(normalized)) return true;",
            "    return keywords.any((k) => k.toLowerCase().contains(normalized));",
            "  }",
            "}",
            "",
            "/// Optional runtime catalog for browsing, searching, and switching styles",
            "/// across all [FlutterIslamicIcons].",
            "///",
            "/// Imported via `package:flutter_islamic_icons/catalog.dart` so apps that",
            "/// only import `package:flutter_islamic_icons/flutter_islamic_icons.dart`",
            "/// preserve full `--tree-shake-icons` optimization.",
            "abstract final class IslamicIconsCatalog {",
            "  /// All paired icon entries in the library.",
            "  static const List<IslamicIconEntry> entries = [",
        ]
    )

    for entry in manifest:
        kws = ", ".join(f"'{escape_dart_str(k)}'" for k in entry.get("keywords", []))
        cat_lines.extend(
            [
                "    IslamicIconEntry(",
                f"      id: '{escape_dart_str(entry['id'])}',",
                f"      label: '{escape_dart_str(entry['label'])}',",
                f"      description: '{escape_dart_str(entry.get('description', ''))}',",
                f"      category: IslamicIconCategory.{entry['category']},",
                f"      regularName: '{escape_dart_str(entry['dartName'])}',",
                f"      solidName: '{escape_dart_str(entry['solidDartName'])}',",
                f"      regular: FlutterIslamicIcons.{entry['dartName']},",
                f"      solid: FlutterIslamicIcons.{entry['solidDartName']},",
                f"      keywords: [{kws}],",
                "    ),",
            ]
        )

    cat_lines.extend(
        [
            "  ];",
            "",
            "  /// Map from every Dart getter name to its corresponding [IconData].",
            "  static final Map<String, IconData> byName = Map.unmodifiable({",
            "    for (final entry in entries) ...{",
            "      entry.regularName: entry.regular,",
            "      entry.solidName: entry.solid,",
            "    },",
            "  });",
            "",
            "  /// Returns all entries belonging to [category].",
            "  static List<IslamicIconEntry> byCategory(IslamicIconCategory category) =>",
            "      entries.where((e) => e.category == category).toList(growable: false);",
            "",
            "  /// Searches entries by name, label, category, description, or keywords.",
            "  static List<IslamicIconEntry> search(",
            "    String query, {",
            "    IslamicIconCategory? category,",
            "  }) {",
            "    return entries",
            "        .where(",
            "          (e) =>",
            "              (category == null || e.category == category) &&",
            "              e.matchesQuery(query),",
            "        )",
            "        .toList(growable: false);",
            "  }",
            "",
            "  /// Finds the [IslamicIconEntry] containing [icon], or `null` if unknown.",
            "  static IslamicIconEntry? entryOf(IconData icon) {",
            "    for (final entry in entries) {",
            "      if (entry.regular == icon || entry.solid == icon) {",
            "        return entry;",
            "      }",
            "    }",
            "    return null;",
            "  }",
            "",
            "  /// Returns the regular outline counterpart of [icon], or [icon] itself",
            "  /// if it is already regular or not found in the catalog.",
            "  static IconData toRegular(IconData icon) =>",
            "      entryOf(icon)?.regular ?? icon;",
            "",
            "  /// Returns the solid filled counterpart of [icon], or [icon] itself",
            "  /// if it is already solid or not found in the catalog.",
            "  static IconData toSolid(IconData icon) =>",
            "      entryOf(icon)?.solid ?? icon;",
            "}",
            "",
            "/// Convenience extensions on [IconData] for switching between Regular and",
            "/// Solid variants and inspecting catalog metadata.",
            "extension IslamicIconDataExtension on IconData {",
            "  /// Catalog entry for this icon, or `null` if it is not from",
            "  /// [FlutterIslamicIcons].",
            "  IslamicIconEntry? get catalogEntry => IslamicIconsCatalog.entryOf(this);",
            "",
            "  /// Whether this icon is the solid filled variant in [IslamicIconsCatalog].",
            "  bool get isSolid => catalogEntry?.solid == this;",
            "",
            "  /// Returns the regular outline counterpart of this icon.",
            "  IconData get asRegular => IslamicIconsCatalog.toRegular(this);",
            "",
            "  /// Returns the solid filled counterpart of this icon.",
            "  IconData get asSolid => IslamicIconsCatalog.toSolid(this);",
            "",
            "  /// Returns this icon in the requested [style].",
            "  IconData withStyle(IslamicIconStyle style) =>",
            "      catalogEntry?.byStyle(style) ?? this;",
            "}",
            "",
        ]
    )

    OUTPUT_CATALOG_DART.write_text("\n".join(cat_lines), encoding="utf-8")


def render_contact_sheet(manifest: List[dict], out_dir: Path) -> List[Path]:
    """Render visual verification contact sheets directly from the compiled TTF."""
    from PIL import Image, ImageDraw, ImageFont

    out_dir.mkdir(parents=True, exist_ok=True)
    font_lg = ImageFont.truetype(str(OUTPUT_TTF), 56)
    font_sm = ImageFont.truetype(str(OUTPUT_TTF), 24)
    try:
        label_font = ImageFont.truetype("arial.ttf", 11)
        title_font = ImageFont.truetype("arialbd.ttf", 15)
    except OSError:
        label_font = ImageFont.load_default()
        title_font = ImageFont.load_default()

    # Split into pages of 36 concepts (72 icons: Regular | Solid side-by-side)
    per_page = 36
    cols = 4  # 4 concept pairs per row => 8 icons per row
    pair_w = 240
    row_h = 112
    header_h = 44

    saved: List[Path] = []
    for page_idx in range(0, len(manifest), per_page):
        chunk = manifest[page_idx : page_idx + per_page]
        rows = (len(chunk) + cols - 1) // cols
        width = cols * pair_w + 20
        height = header_h + rows * row_h + 20
        img = Image.new("RGB", (width, height), (250, 251, 252))
        draw = ImageDraw.Draw(img)

        page_num = page_idx // per_page + 1
        total_pages = (len(manifest) + per_page - 1) // per_page
        draw.text(
            (16, 12),
            f"Flutter Islamic Icons v{FONT_VERSION} — Verification Sheet {page_num}/{total_pages} "
            f"({len(manifest)} concepts / {len(manifest)*2} icons)",
            fill=(15, 23, 42),
            font=title_font,
        )

        for idx, entry in enumerate(chunk):
            r, c = divmod(idx, cols)
            x0 = 10 + c * pair_w
            y0 = header_h + r * row_h

            draw.rounded_rectangle(
                [x0 + 4, y0 + 4, x0 + pair_w - 4, y0 + row_h - 4],
                radius=8,
                fill=(255, 255, 255),
                outline=(226, 232, 240),
            )

            reg_cp = int(entry["codePoint"], 16) if isinstance(entry["codePoint"], str) else int(entry["codePoint"])
            sol_cp = int(entry["solidCodePoint"], 16) if isinstance(entry["solidCodePoint"], str) else int(entry["solidCodePoint"])

            # Draw Regular (56px) + Regular (24px) + Solid (56px) + Solid (24px)
            for offset_x, cp, fnt, col in [
                (18, reg_cp, font_lg, (15, 81, 50)),
                (82, reg_cp, font_sm, (51, 65, 85)),
                (122, sol_cp, font_lg, (15, 81, 50)),
                (186, sol_cp, font_sm, (51, 65, 85)),
            ]:
                ch = chr(cp)
                bbox = draw.textbbox((0, 0), ch, font=fnt)
                gw = bbox[2] - bbox[0]
                gh = bbox[3] - bbox[1]
                box_s = 60 if fnt is font_lg else 30
                gx = x0 + offset_x + (box_s - gw) // 2 - bbox[0]
                gy = y0 + 10 + (62 - gh) // 2 - bbox[1]
                draw.text((gx, gy), ch, fill=col, font=fnt)

            draw.text(
                (x0 + 12, y0 + 78),
                f"{entry['dartName']} / {entry['solidDartName']}"[:34],
                fill=(30, 41, 59),
                font=label_font,
            )
            draw.text(
                (x0 + 12, y0 + 92),
                f"0x{reg_cp:04x} | 0x{sol_cp:04x}  [{entry['category']}]"[:36],
                fill=(100, 116, 139),
                font=label_font,
            )

        out_path = out_dir / f"sheet_{page_num}.png"
        img.save(str(out_path))
        saved.append(out_path)

    return saved


CATEGORY_META = {
    "sacredPlaces": ("Sacred Places", "0xe810"),
    "prayerAndWorship": ("Prayer & Worship", "0xe817"),
    "prayerTimes": ("Prayer Times", "0xe886"),
    "quranAndKnowledge": ("Quran & Knowledge", "0xe89a"),
    "dhikrAndTasbih": ("Dhikr & Tasbih", "0xe84a"),
    "ramadanAndEid": ("Ramadan & Eid", "0xe8b8"),
    "charityAndHalal": ("Charity & Halal", "0xe95c"),
    "hajjAndUmrah": ("Hajj & Umrah", "0xe8e2"),
    "peopleAndCommunity": ("People & Community", "0xe811"),
    "symbolsAndCalligraphy": ("Calligraphy", "0xe803"),
    "qurbanAndNature": ("Qurban & Nature", "0xe902"),
}


def sync_docs_assets(manifest: List[dict]) -> None:
    """Keep the static GitHub Pages explorer under docs/ synced with compiled assets."""
    if not DOCS_DIR.exists():
        return

    DOCS_FONT.parent.mkdir(parents=True, exist_ok=True)
    shutil.copy2(OUTPUT_TTF, DOCS_FONT)

    categories = []
    for cat_id, cat_name in CATEGORY_ENUM_ORDER:
        short_name, icon_cp = CATEGORY_META[cat_id]
        categories.append(
            {
                "id": cat_id,
                "name": cat_name,
                "shortName": short_name,
                "icon": icon_cp,
            }
        )

    payload = {
        "version": FONT_VERSION,
        "packageName": FONT_PACKAGE,
        "repository": "https://github.com/erbasaran/flutter_islamic_icons",
        "pubUrl": "https://pub.dev/packages/flutter_islamic_icons",
        "categories": categories,
        "icons": manifest,
    }
    js_source = (
        "// GENERATED FROM tool/icons_manifest.json — DO NOT EDIT BY HAND.\n"
        f"window.ISLAMIC_ICONS_DATA = {json.dumps(payload, ensure_ascii=False, separators=(',', ':'))};\n"
    )
    DOCS_DATA_JS.write_text(js_source, encoding="utf-8")


def main() -> int:
    parser = argparse.ArgumentParser(description="Build IslamicIcons.ttf and Dart sources from SVGs.")
    parser.add_argument("--sheets", type=Path, default=None, help="Optional directory to render verification PNG sheets.")
    args = parser.parse_args()

    if not MANIFEST_PATH.exists():
        print(f"ERROR: Manifest not found: {MANIFEST_PATH}", file=sys.stderr)
        return 1

    manifest = json.loads(MANIFEST_PATH.read_text(encoding="utf-8"))
    validate_manifest(manifest)
    cmap = build_ttf(manifest)
    generate_dart_files(manifest)
    sync_docs_assets(manifest)

    print(f"Built {OUTPUT_TTF} ({len(cmap)} glyphs, {OUTPUT_TTF.stat().st_size:,} bytes)")
    print(f"Generated {OUTPUT_ICONS_DART}")
    print(f"Generated {OUTPUT_CATALOG_DART}")
    if DOCS_DIR.exists():
        print(f"Synced {DOCS_FONT} and {DOCS_DATA_JS}")

    if args.sheets is not None:
        sheets = render_contact_sheet(manifest, args.sheets)
        for s in sheets:
            print(f"Rendered contact sheet: {s}")

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
