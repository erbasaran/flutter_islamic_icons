## 2.0.0

### Major Expansion & Modernization
- **Expanded from 78 to 376 icons (188 paired concepts)**: every icon now ships with both a **Regular (outline)** and **Solid (filled)** variant with zero unpaired icons.
- **Best-of-Breed Curation with [Islamicons](https://islamicons.org) (MIT License)**:
  - Integrated and paired high-craft human-drawn Islamic icon designs (including authentic Arabic `halal`, `haram`, `hadith`, `tajweed`, `diacritics`, `arabicFontSize`, `masjidAlHaram`, `masjidNabawi`, `alAqsa`, `domeOfTheRock`, `adhan`, `tashahhud`, `taslim`, `iqama`, `tarawih`, `khutbah`, `prayerTracker`, `qadaPrayer`, `ghusl`, `funeralPrayer`, `surah`, `juz`, `khatm`, `hifz`, `tafsir`, `quranSearch`, `ayahRepeat`, `ayahTranslation`, `qari`, `fiqh`, `aqidah`, `seerah`, `fatwa`, `halaqah`, `ruqyah`, `wird`, `adhkarMorning`, `adhkarEvening`, `adhkarSleep`, `adhkarFood`, `salawat`, `suhoorAlarm`, `qadaFast`, `lastTenNights`, `noPork`, `noRiba`, `sadaqahJariyah`, `waterWell`, `orphanCare`, `inheritance`, `umrah`, `talbiyah`, `halq`, `scholar`, `niqab`, `pillarsOfIslam`, `pillarsOfIman`, and more) alongside bespoke custom icons (`oilLamp`, `ketupat`, `cannon`, `oud`, `attar`, `kufi`, `goat`, `fajr`–`isha` prayer time suite, `islamicPattern`, etc.).
  - Full MIT License attribution added in `LICENSE`, `THIRD_PARTY_NOTICES.md`, and `README.md`.
- **Completed & fixed all 42 legacy v1.0.2 icon pairs**:
  - Preserved **100% legacy getter names and codepoints** (`0xe800`–`0xe84f`) for all 78 v1.0.2 icons.
  - Added missing counterparts: `minaret`, `solidCalendar`, `solidLocationMosque`, `solidIslam`, `solidRamadan`, and `solidAllahText`.
  - Fixed previously solid-rendered outline icons (`cow`, `sheep`, `tasbih3`, `calendar`, `locationMosque`, `islam`, `allahText`) so every non-`solid` icon is Regular outline and every `solid*` icon is Solid filled.
- **Developer Ergonomics**:
  - Added lightweight, tree-shake-safe `IslamicIcon` widget and `IslamicIcon.toggle(regular: ..., solid: ..., isSolid: ...)` constructor.
  - Added optional `package:flutter_islamic_icons/catalog.dart` exposing `IslamicIconsCatalog`, multilingual search (English, Arabic transliteration, Turkish), category filtering, and `IconData` extensions (`.asSolid`, `.asRegular`, `.withStyle(...)`, `.isSolid`, `.catalogEntry`).
- **Rebuilt TrueType font (`IslamicIcons.ttf`) from clean SVG sources**:
  - Included all 376 normalized `24x24` `fill="currentColor"` SVGs under `assets/svg/regular/` and `assets/svg/solid/`.
  - Upgraded TTF metrics to `1024` UPM (`ascent: 1024`, `descent: 0`, uniform `1024` advance width, valid OS/2 v4 and post v2 tables, verified TrueType contours).
  - Added reproducible `tool/build_icons.py` compiler and `tool/icons_manifest.json`.
- **Dart 3 & Flutter 3 modernization**: updated SDK constraints (`>=3.0.0 <4.0.0`, Flutter `>=3.10.0`), strict lints, full Dartdoc documentation, binary TTF parser tests, modernized Material 3 example app, and refreshed showcase screenshots.

## 1.0.2

- Updated `tasbih2` and `solidTasbih2` icons.

## 1.0.1

- Updated README.

## 1.0.0

- Initial version with 78 Islamic icons.
