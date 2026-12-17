# flutter_islamic_icons

[![pub package](https://img.shields.io/pub/v/flutter_islamic_icons.svg)](https://pub.dev/packages/flutter_islamic_icons)
[![Live Icon Explorer](https://img.shields.io/badge/Icon%20Explorer-GitHub%20Pages-0E4D37.svg)](https://erbasaran.github.io/flutter_islamic_icons/)
[![License: BSD-2-Clause](https://img.shields.io/badge/license-BSD--2--Clause-blue.svg)](LICENSE)

A comprehensive, production-grade collection of **376 Islamic icons** (**188 concepts**, every single one available in both **Regular** outline and **Solid** filled styles) for Flutter.

Built from normalized `24x24` vector SVGs compiled into a crisp `1024`-UPM TrueType font (`IslamicIcons.ttf`) with **100% `--tree-shake-icons` compatibility**, zero third-party runtime dependencies, and full **Dart 3 / Flutter 3** support.

![Flutter Islamic Icons Showcase](https://raw.githubusercontent.com/erbasaran/flutter_islamic_icons/main/doc/showcase.png)

<p align="center">
  <img src="https://raw.githubusercontent.com/erbasaran/flutter_islamic_icons/main/example/screen1.png" width="320" alt="Material 3 Light Gallery Preview">
  &nbsp;&nbsp;
  <img src="https://raw.githubusercontent.com/erbasaran/flutter_islamic_icons/main/example/screen2.png" width="320" alt="Dark Mode & Icon Inspector Preview">
</p>

## Features

- **376 Paired Icons (188 Regular + 188 Solid)**: Every concept ships as both `iconName` (Regular outline) and `solidIconName` (Solid filled).
- **11 Comprehensive Islamic Categories**:
  - **Sacred Places**: `kaaba`, `mosque`, `masjidAlHaram`, `masjidNabawi`, `alAqsa`, `domeOfTheRock`, `mihrab`, `minbar`, `maqamIbrahim`
  - **Prayer & Worship**: `qiyam`, `ruku`, `kowtow`, `tashahhud`, `taslim`, `takbir`, `adhan`, `adhanOff`, `iqama`, `tarawih`, `khutbah`, `prayerTracker`, `qadaPrayer`, `wudhu`, `ghusl`, `tayammum`, `ibrik`, `miswak`, `funeralPrayer`
  - **Prayer Times**: `fajr`, `shuruq`, `duha`, `dhuhr`, `asr`, `maghrib`, `isha`, `midnight`, `lastThirdNight`, `tahajjud`, `prayerClock`, `hijriCalendar`, `lunarPhases`
  - **Quran & Knowledge**: `quran`, `quran2`, `quranRehal`, `quranAudio`, `quranSearch`, `surah`, `juz`, `khatm`, `hifz`, `tafsir`, `tajweed`, `ayahMark`, `sajdahMark`, `hizbMark`, `ayahRepeat`, `ayahTranslation`, `diacritics`, `diacriticsOff`, `arabicFontSize`, `hadith`, `fiqh`, `aqidah`, `seerah`, `fatwa`, `qari`, `qalam`, `ruqyah`, `wird`
  - **Dhikr & Adhkar**: `tasbih`, `zikirmatik`, `adhkarMorning`, `adhkarEvening`, `adhkarSleep`, `adhkarFood`, `salawat`, `dhikrHeart`, `dhikrCounter`
  - **Ramadan & Eid**: `ramadan`, `fanous`, `oilLamp`, `dates`, `suhoor`, `suhoorAlarm`, `iftarMeal`, `laylatulQadr`, `lastTenNights`, `qadaFast`, `eidGift`, `eidBanner`, `ketupat`, `cannon`, `hilalSighting`, `fasting`
  - **Charity, Finance & Halal**: `zakat`, `zakatCalculator`, `sadaqah`, `sadaqahBox`, `sadaqahJariyah`, `waterWell`, `orphanCare`, `fitrah`, `waqf`, `inheritance`, `halal`, `haram`, `halalBadge`, `halalFood`, `noPork`, `noAlcohol`, `noRiba`, `islamicScale`
  - **Hajj & Umrah**: `hadji`, `umrah`, `tawaf`, `safaMarwa`, `arafat`, `jamarat`, `tentMina`, `zamzam`, `ihram`, `talbiyah`, `halq`
  - **Calligraphy, Community & Qurban**: `allah`, `allahText`, `allah99`, `mohammad`, `islam`, `tawhid`, `pillarsOfIslam`, `pillarsOfIman`, `islamicStar`, `islamicPattern`, `oud`, `attar`, `scholar`, `kufi`, `niqab`, `nikah`, `janazah`, `cow`, `sheep`, `goat`, `camel`, `palmTree`
- **Tree-Shakeable by Default**: Every icon is a `static const IconData` constant so Flutter release builds automatically strip unused glyphs.
- **Ergonomic `IslamicIcon` Widget**: Supports effortless Regular ↔ Solid toggling via `IslamicIcon.toggle(...)` without breaking `--tree-shake-icons`.
- **100% Backwards-Compatible Names & Codepoints**: All 78 v1.0.2 icon getters remain intact at their original codepoints (`0xe800`–`0xe84f`).
- **Single Source of Truth SVGs**: All 376 normalized `24x24` `fill="currentColor"` SVGs live in `assets/svg/regular/` and `assets/svg/solid/` with a reproducible build pipeline in `tool/`.
- **Optional Runtime Catalog**: Import `package:flutter_islamic_icons/catalog.dart` for multilingual search (English, Arabic transliteration, Turkish), category filtering, and `.asSolid` / `.asRegular` extensions.

## Installation

Add `flutter_islamic_icons` to your `pubspec.yaml`:

```yaml
dependencies:
  flutter_islamic_icons: ^2.0.0
```

Then run:

```bash
flutter pub get
```

## Usage

### 1. Standard Flutter `Icon` (Tree-Shakeable)

```dart
import 'package:flutter/material.dart';
import 'package:flutter_islamic_icons/flutter_islamic_icons.dart';

class PrayerHeader extends StatelessWidget {
  const PrayerHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Icon(FlutterIslamicIcons.masjidNabawi, size: 32),
        Icon(FlutterIslamicIcons.solidKaaba, size: 32),
        Icon(FlutterIslamicIcons.quranRehal, size: 32),
        Icon(FlutterIslamicIcons.solidZikirmatik, size: 32),
        Icon(FlutterIslamicIcons.halal, size: 32),
      ],
    );
  }
}
```

### 2. Effortless Regular ↔ Solid Toggle (`IslamicIcon`)

Ideal for `NavigationBar`, `BottomNavigationBar`, tabs, and active states while preserving 100% `--tree-shake-icons` optimization:

```dart
IslamicIcon.toggle(
  regular: FlutterIslamicIcons.mosque,
  solid: FlutterIslamicIcons.solidMosque,
  isSolid: currentIndex == 0,
  size: 26,
  color: Theme.of(context).colorScheme.primary,
)
```

### 3. Runtime Search, Categories & Extensions (Optional)

For icon pickers, settings screens, or interactive browsers, import `catalog.dart`:

```dart
import 'package:flutter_islamic_icons/catalog.dart';

// Filter by category
final quranIcons = IslamicIconsCatalog.byCategory(
  IslamicIconCategory.quranAndKnowledge,
);

// Search using English, Arabic transliteration, or Turkish keywords
final results = IslamicIconsCatalog.search('ramazan');

// Convert dynamically between Regular and Solid via extension getters
final solidIcon = FlutterIslamicIcons.masjidNabawi.asSolid;
final regularIcon = FlutterIslamicIcons.solidHalal.asRegular;
```

> **Tree-Shaking Note**: Keep `import 'package:flutter_islamic_icons/flutter_islamic_icons.dart';` in normal production screens so `IslamicIconsCatalog` is not referenced and Flutter strips unused font glyphs automatically.

## Icon Categories Overview

| Category | Pairs | Total Icons | Highlights |
| --- | ---: | ---: | --- |
| Sacred Places & Architecture | 17 | 34 | `kaaba`, `mosque`, `masjidAlHaram`, `masjidNabawi`, `alAqsa`, `domeOfTheRock`, `mihrab`, `minbar` |
| Prayer & Worship | 30 | 60 | `qiyam`, `ruku`, `kowtow`, `tashahhud`, `taslim`, `adhan`, `iqama`, `tarawih`, `khutbah`, `prayerTracker`, `wudhu`, `ghusl` |
| Prayer Times & Astronomy | 13 | 26 | `fajr`, `shuruq`, `duha`, `dhuhr`, `asr`, `maghrib`, `isha`, `midnight`, `lastThirdNight`, `tahajjud`, `hijriCalendar` |
| Quran & Knowledge | 33 | 66 | `quranRehal`, `surah`, `juz`, `khatm`, `hifz`, `tafsir`, `tajweed`, `ayahMark`, `diacritics`, `arabicFontSize`, `hadith`, `fiqh`, `seerah` |
| Dhikr & Tasbih | 13 | 26 | `tasbih`, `zikirmatik`, `adhkarMorning`, `adhkarEvening`, `adhkarSleep`, `adhkarFood`, `salawat`, `dhikrHeart` |
| Ramadan & Eid | 22 | 44 | `ramadan`, `fanous`, `oilLamp`, `dates`, `suhoor`, `suhoorAlarm`, `iftarMeal`, `laylatulQadr`, `lastTenNights`, `ketupat`, `cannon` |
| Charity, Zakat & Halal | 18 | 36 | `zakat`, `sadaqah`, `sadaqahJariyah`, `waterWell`, `orphanCare`, `waqf`, `halal`, `haram`, `noPork`, `noAlcohol`, `noRiba`, `inheritance` |
| Hajj & Umrah | 11 | 22 | `hadji`, `umrah`, `tawaf`, `safaMarwa`, `arafat`, `jamarat`, `tentMina`, `zamzam`, `ihram`, `talbiyah`, `halq` |
| People & Community | 12 | 24 | `muslim`, `muslimah`, `scholar`, `kufi`, `niqab`, `community`, `family`, `nikah`, `janazah` |
| Calligraphy & Symbols | 14 | 28 | `allah`, `allahText`, `allah99`, `mohammad`, `islam`, `tawhid`, `pillarsOfIslam`, `pillarsOfIman`, `islamicPattern`, `oud`, `attar` |
| Qurban & Nature | 5 | 10 | `cow`, `sheep`, `goat`, `camel`, `palmTree` |
| **Total** | **188** | **376** | **100% Regular & Solid paired** |

## Regenerating the Font from SVGs

See [tool/README.md](tool/README.md) for instructions on editing or adding SVGs under `assets/svg/` and rebuilding `assets/fonts/IslamicIcons.ttf` and the generated Dart sources.

## License & Attribution

- `flutter_islamic_icons` is licensed under the [BSD 2-Clause License](LICENSE).
- Selected SVG icons (and their paired solid derivatives) incorporate or adapt open-source artwork from [Islamicons](https://islamicons.org) (`Copyright (c) 2026 Nureddin Haji`) under the **MIT License**. See [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md) for the full notice.
