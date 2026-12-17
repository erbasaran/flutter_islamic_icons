# flutter_islamic_icons

[![pub package](https://img.shields.io/pub/v/flutter_islamic_icons.svg)](https://pub.dev/packages/flutter_islamic_icons)
[![Interactive Icon Explorer](https://img.shields.io/badge/Icon%20Explorer-Browse%20All%20376%20Icons-0E4D37.svg)](https://erbasaran.github.io/flutter_islamic_icons/)
[![Icons](https://img.shields.io/badge/icons-376%20(188%20pairs)-C89D3C.svg)](https://erbasaran.github.io/flutter_islamic_icons/)
[![License: BSD-2-Clause](https://img.shields.io/badge/license-BSD--2--Clause-blue.svg)](LICENSE)

**376 crisp Islamic icons (188 Regular & Solid pairs) across 11 categories — built for Flutter.**

Compiled from normalized `24x24` vector SVGs into a single `1024`-UPM TrueType font (`IslamicIcons.ttf`) with **100% `--tree-shake-icons` compatibility**, zero third-party runtime dependencies, and full **Dart 3 / Flutter 3** support.

[![Flutter Islamic Icons Showcase](https://raw.githubusercontent.com/erbasaran/flutter_islamic_icons/main/example/showcase.png)](https://erbasaran.github.io/flutter_islamic_icons/)

> **Explore & Search All 376 Icons Online → [erbasaran.github.io/flutter_islamic_icons](https://erbasaran.github.io/flutter_islamic_icons/)**
> Instantly search by **English, Arabic transliteration, or Turkish** (`kaaba`, `namaz`, `quran`, `ramazan`, `halal`), switch between **Paired / Regular / Solid** views, preview custom sizes & colors, and copy Flutter snippets or download `24x24` SVGs in one click.

<p align="center">
  <img src="https://raw.githubusercontent.com/erbasaran/flutter_islamic_icons/main/example/screen1.png" width="290" alt="Material 3 Light Gallery Preview">
  &nbsp;&nbsp;&nbsp;
  <img src="https://raw.githubusercontent.com/erbasaran/flutter_islamic_icons/main/example/screen2.png" width="290" alt="Dark Mode & Icon Inspector Preview">
</p>

## Highlights

- **376 Paired Icons (188 Regular + 188 Solid)** — Every concept ships as `iconName` (outline) and `solidIconName` (filled) for seamless active/inactive UI states.
- **100% Tree-Shakeable** — Every icon is a `static const IconData`, so Flutter release builds strip unused glyphs automatically.
- **Built-in `IslamicIcon.toggle`** — Effortless Regular ↔ Solid switching in tabs, navigation bars, and toggle buttons without breaking tree-shaking.
- **Optional Runtime Catalog** — Import `catalog.dart` for multilingual search, category filtering, and `.asSolid` / `.asRegular` extensions.
- **Backwards-Compatible** — All 78 v1.0.2 icon names and codepoints (`0xe800`–`0xe84f`) remain intact.
- **Single-Source SVGs** — All 376 normalized `24x24` SVGs live in `assets/svg/` with a reproducible Python build pipeline in `tool/`.

## Installation

```bash
flutter pub add flutter_islamic_icons
```

Or add it manually to your `pubspec.yaml`:

```yaml
dependencies:
  flutter_islamic_icons: ^2.0.0
```

## Quick Examples

### 1. Standard Flutter `Icon` (Tree-Shakeable)

```dart
import 'package:flutter/material.dart';
import 'package:flutter_islamic_icons/flutter_islamic_icons.dart';

class PrayerTimesRow extends StatelessWidget {
  const PrayerTimesRow({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Icon(FlutterIslamicIcons.fajr, size: 28),
        Icon(FlutterIslamicIcons.solidDhuhr, size: 28, color: Color(0xFF0E4D37)),
        Icon(FlutterIslamicIcons.asr, size: 28),
        Icon(FlutterIslamicIcons.maghrib, size: 28),
        Icon(FlutterIslamicIcons.isha, size: 28),
      ],
    );
  }
}
```

### 2. Regular ↔ Solid Active States (`IslamicIcon.toggle`)

Switch cleanly between outline and filled icons in `NavigationBar`, `BottomNavigationBar`, or tabs while keeping full `--tree-shake-icons` support:

```dart
import 'package:flutter/material.dart';
import 'package:flutter_islamic_icons/flutter_islamic_icons.dart';

NavigationBar(
  selectedIndex: currentIndex,
  onDestinationSelected: onTabChanged,
  destinations: [
    NavigationDestination(
      icon: IslamicIcon.toggle(
        regular: FlutterIslamicIcons.mosque,
        solid: FlutterIslamicIcons.solidMosque,
        isSolid: currentIndex == 0,
      ),
      label: 'Prayer',
    ),
    NavigationDestination(
      icon: IslamicIcon.toggle(
        regular: FlutterIslamicIcons.quranRehal,
        solid: FlutterIslamicIcons.solidQuranRehal,
        isSolid: currentIndex == 1,
      ),
      label: 'Quran',
    ),
    NavigationDestination(
      icon: IslamicIcon.toggle(
        regular: FlutterIslamicIcons.zikirmatik,
        solid: FlutterIslamicIcons.solidZikirmatik,
        isSolid: currentIndex == 2,
      ),
      label: 'Dhikr',
    ),
  ],
)
```

### 3. Multilingual Search & Style Extensions (Optional)

For icon pickers or dynamic browsers, import `package:flutter_islamic_icons/catalog.dart`:

```dart
import 'package:flutter_islamic_icons/catalog.dart';

// Search in English, Arabic transliteration, or Turkish
final results = IslamicIconsCatalog.search('ramazan');

// Filter by semantic category
final quranIcons = IslamicIconsCatalog.byCategory(
  IslamicIconCategory.quranAndKnowledge,
);

// Convert dynamically between Regular and Solid
final solid = FlutterIslamicIcons.masjidNabawi.asSolid;
final regular = FlutterIslamicIcons.solidHalal.asRegular;
```

> **Tree-Shaking Tip:** Keep `import 'package:flutter_islamic_icons/flutter_islamic_icons.dart';` in normal production screens so `IslamicIconsCatalog` is not referenced and Flutter strips unused glyphs automatically.

## Categories at a Glance

Click any category to preview and search its icons live in the **[Interactive Icon Explorer](https://erbasaran.github.io/flutter_islamic_icons/)**:

| Category | Pairs | Icons | Highlights |
| --- | ---: | ---: | --- |
| [Sacred Places & Architecture](https://erbasaran.github.io/flutter_islamic_icons/?cat=sacredPlaces) | 17 | 34 | `kaaba`, `mosque`, `masjidAlHaram`, `masjidNabawi`, `alAqsa`, `mihrab` |
| [Prayer & Worship](https://erbasaran.github.io/flutter_islamic_icons/?cat=prayerAndWorship) | 30 | 60 | `qiyam`, `ruku`, `kowtow`, `adhan`, `iqama`, `tarawih`, `wudhu` |
| [Prayer Times & Astronomy](https://erbasaran.github.io/flutter_islamic_icons/?cat=prayerTimes) | 13 | 26 | `fajr`, `shuruq`, `dhuhr`, `asr`, `maghrib`, `isha`, `hijriCalendar` |
| [Quran & Knowledge](https://erbasaran.github.io/flutter_islamic_icons/?cat=quranAndKnowledge) | 33 | 66 | `quranRehal`, `surah`, `juz`, `hifz`, `tajweed`, `diacritics`, `hadith` |
| [Dhikr & Tasbih](https://erbasaran.github.io/flutter_islamic_icons/?cat=dhikrAndTasbih) | 13 | 26 | `tasbih`, `zikirmatik`, `adhkarMorning`, `adhkarEvening`, `salawat` |
| [Ramadan & Eid](https://erbasaran.github.io/flutter_islamic_icons/?cat=ramadanAndEid) | 22 | 44 | `ramadan`, `fanous`, `oilLamp`, `dates`, `suhoor`, `iftarMeal`, `laylatulQadr` |
| [Charity, Zakat & Halal](https://erbasaran.github.io/flutter_islamic_icons/?cat=charityAndHalal) | 18 | 36 | `zakat`, `sadaqahJariyah`, `waqf`, `halal`, `haram`, `noPork`, `noRiba` |
| [Hajj & Umrah](https://erbasaran.github.io/flutter_islamic_icons/?cat=hajjAndUmrah) | 11 | 22 | `hadji`, `umrah`, `tawaf`, `safaMarwa`, `arafat`, `zamzam`, `ihram` |
| [People & Community](https://erbasaran.github.io/flutter_islamic_icons/?cat=peopleAndCommunity) | 12 | 24 | `muslim`, `muslimah`, `scholar`, `kufi`, `niqab`, `nikah`, `family` |
| [Calligraphy & Symbols](https://erbasaran.github.io/flutter_islamic_icons/?cat=symbolsAndCalligraphy) | 14 | 28 | `allah`, `allahText`, `allah99`, `mohammad`, `islam`, `islamicPattern` |
| [Qurban & Nature](https://erbasaran.github.io/flutter_islamic_icons/?cat=qurbanAndNature) | 5 | 10 | `cow`, `sheep`, `goat`, `camel`, `palmTree` |
| **[All Icons](https://erbasaran.github.io/flutter_islamic_icons/)** | **188** | **376** | **100% Regular & Solid paired** |

## Regenerating the Font from SVGs

See [tool/README.md](tool/README.md) to edit or add `24x24` SVGs under `assets/svg/` and rebuild `IslamicIcons.ttf`, generated Dart files, and the GitHub Pages catalog.

## License & Attribution

- Licensed under the [BSD 2-Clause License](LICENSE).
- Selected SVG icons (and their paired solid derivatives) incorporate or adapt open-source artwork from [Islamicons](https://islamicons.org) (`Copyright (c) 2026 Nureddin Haji`) under the **MIT License**. See [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md) for details.
