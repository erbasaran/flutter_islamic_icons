# Icon Font Build Pipeline

`assets/svg/` is the single source of truth for `assets/fonts/IslamicIcons.ttf`
and the generated Dart files under `lib/src/`.

## Directory Layout

- `assets/svg/regular/<id>.svg` — Regular (outline) `24x24` SVGs (`fill="currentColor"`).
- `assets/svg/solid/<id>.svg` — Solid (filled) `24x24` SVGs (`fill="currentColor"`).
- `tool/icons_manifest.json` — Stable codepoint map, Dart names, categories, and search keywords.
- `tool/build_icons.py` — Deterministic compiler that validates SVGs, builds `IslamicIcons.ttf`, verifies compiled glyph tables/bounds, and regenerates Dart code.

## SVG Requirements

Every SVG in `assets/svg/` must:
1. Use a square `viewBox="0 0 24 24"` with optical padding inside `[2, 22]`.
2. Contain expanded filled outlines (`fill="currentColor"`), not unexpanded strokes.
3. Have non-overlapping simplified paths with valid non-zero winding order.

## Regenerating the Font and Dart Code

```bash
python -m venv .venv
.venv/Scripts/pip install -r tool/requirements.txt   # macOS/Linux: .venv/bin/pip
.venv/Scripts/python tool/build_icons.py
```

To also export high-resolution visual verification sheets rendered directly from
the compiled TTF:

```bash
.venv/Scripts/python tool/build_icons.py --sheets build/verification_sheets
```

After regenerating, format and verify the Flutter package:

```bash
dart format .
flutter analyze
flutter test
```
