// GENERATED CODE - DO NOT MODIFY BY HAND.
// Run `python tool/build_icons.py` to regenerate from `assets/svg/`.

import 'package:flutter/widgets.dart';

import 'flutter_islamic_icons_data.dart';

/// Visual weight style of an icon in [FlutterIslamicIcons].
enum IslamicIconStyle {
  /// Regular outline icon style.
  regular,

  /// Solid filled icon style.
  solid,
}

/// Semantic categories grouping the icons in [FlutterIslamicIcons].
enum IslamicIconCategory {
  /// Sacred Places & Architecture.
  sacredPlaces('Sacred Places & Architecture'),

  /// Prayer & Worship.
  prayerAndWorship('Prayer & Worship'),

  /// Prayer Times & Astronomy.
  prayerTimes('Prayer Times & Astronomy'),

  /// Quran & Knowledge.
  quranAndKnowledge('Quran & Knowledge'),

  /// Dhikr & Tasbih.
  dhikrAndTasbih('Dhikr & Tasbih'),

  /// Ramadan & Eid.
  ramadanAndEid('Ramadan & Eid'),

  /// Charity, Zakat & Halal.
  charityAndHalal('Charity, Zakat & Halal'),

  /// Hajj & Umrah.
  hajjAndUmrah('Hajj & Umrah'),

  /// People & Community.
  peopleAndCommunity('People & Community'),

  /// Calligraphy & Symbols.
  symbolsAndCalligraphy('Calligraphy & Symbols'),

  /// Qurban & Nature.
  qurbanAndNature('Qurban & Nature');

  /// Creates a category with its human-readable [displayName].
  const IslamicIconCategory(this.displayName);

  /// Human-readable display title for this category.
  final String displayName;
}

/// Metadata describing a paired Islamic icon concept (Regular + Solid).
class IslamicIconEntry {
  /// Creates an [IslamicIconEntry].
  const IslamicIconEntry({
    required this.id,
    required this.label,
    required this.description,
    required this.category,
    required this.regularName,
    required this.solidName,
    required this.regular,
    required this.solid,
    required this.keywords,
  });

  /// Stable snake_case identifier matching the SVG file name.
  final String id;

  /// Human-readable display label.
  final String label;

  /// Short description of the icon meaning.
  final String description;

  /// Category this icon belongs to.
  final IslamicIconCategory category;

  /// Dart getter name on [FlutterIslamicIcons] for the regular icon.
  final String regularName;

  /// Dart getter name on [FlutterIslamicIcons] for the solid icon.
  final String solidName;

  /// Regular outline [IconData].
  final IconData regular;

  /// Solid filled [IconData].
  final IconData solid;

  /// Search keywords (English, Arabic transliteration, and Turkish).
  final List<String> keywords;

  /// Returns either [regular] or [solid] according to [style].
  IconData byStyle(IslamicIconStyle style) =>
      style == IslamicIconStyle.solid ? solid : regular;

  /// Returns whether this entry matches a case-insensitive search [query].
  bool matchesQuery(String query) {
    final normalized = query.trim().toLowerCase();
    if (normalized.isEmpty) return true;
    if (label.toLowerCase().contains(normalized)) return true;
    if (id.contains(normalized)) return true;
    if (regularName.toLowerCase().contains(normalized)) return true;
    if (solidName.toLowerCase().contains(normalized)) return true;
    if (description.toLowerCase().contains(normalized)) return true;
    if (category.displayName.toLowerCase().contains(normalized)) return true;
    return keywords.any((k) => k.toLowerCase().contains(normalized));
  }
}

/// Optional runtime catalog for browsing, searching, and switching styles
/// across all [FlutterIslamicIcons].
///
/// Imported via `package:flutter_islamic_icons/catalog.dart` so apps that
/// only import `package:flutter_islamic_icons/flutter_islamic_icons.dart`
/// preserve full `--tree-shake-icons` optimization.
abstract final class IslamicIconsCatalog {
  /// All paired icon entries in the library.
  static const List<IslamicIconEntry> entries = [
    IslamicIconEntry(
      id: 'kaaba',
      label: 'Kaaba',
      description: 'The Holy Kaaba in Masjid al-Haram, Mecca.',
      category: IslamicIconCategory.sacredPlaces,
      regularName: 'kaaba',
      solidName: 'solidKaaba',
      regular: FlutterIslamicIcons.kaaba,
      solid: FlutterIslamicIcons.solidKaaba,
      keywords: ['kaaba', 'kabe', 'mecca', 'mekke', 'haram', 'qibla', 'hajj'],
    ),
    IslamicIconEntry(
      id: 'mosque',
      label: 'Mosque',
      description: 'Traditional Islamic mosque with dome and minaret.',
      category: IslamicIconCategory.sacredPlaces,
      regularName: 'mosque',
      solidName: 'solidMosque',
      regular: FlutterIslamicIcons.mosque,
      solid: FlutterIslamicIcons.solidMosque,
      keywords: [
        'mosque',
        'cami',
        'masjid',
        'mescid',
        'dome',
        'kubbe',
        'minaret'
      ],
    ),
    IslamicIconEntry(
      id: 'minaret',
      label: 'Minaret',
      description: 'Mosque minaret tower crowned with a crescent.',
      category: IslamicIconCategory.sacredPlaces,
      regularName: 'minaret',
      solidName: 'solidMinaret',
      regular: FlutterIslamicIcons.minaret,
      solid: FlutterIslamicIcons.solidMinaret,
      keywords: ['minaret', 'minare', 'mosque', 'adhan', 'ezan', 'tower'],
    ),
    IslamicIconEntry(
      id: 'location_mosque',
      label: 'Mosque Location',
      description: 'Map pin marking a nearby mosque.',
      category: IslamicIconCategory.sacredPlaces,
      regularName: 'locationMosque',
      solidName: 'solidLocationMosque',
      regular: FlutterIslamicIcons.locationMosque,
      solid: FlutterIslamicIcons.solidLocationMosque,
      keywords: ['location', 'mosque', 'cami', 'konum', 'pin', 'map', 'nearby'],
    ),
    IslamicIconEntry(
      id: 'prayer',
      label: 'Dua Hands',
      description: 'Raised hands in supplication (Dua).',
      category: IslamicIconCategory.prayerAndWorship,
      regularName: 'prayer',
      solidName: 'solidPrayer',
      regular: FlutterIslamicIcons.prayer,
      solid: FlutterIslamicIcons.solidPrayer,
      keywords: ['dua', 'prayer', 'supplication', 'hands', 'amin', 'eller'],
    ),
    IslamicIconEntry(
      id: 'praying_person',
      label: 'Sitting Prayer',
      description: 'Person sitting in Tashahhud / Dua posture.',
      category: IslamicIconCategory.prayerAndWorship,
      regularName: 'prayingPerson',
      solidName: 'solidPrayingPerson',
      regular: FlutterIslamicIcons.prayingPerson,
      solid: FlutterIslamicIcons.solidPrayingPerson,
      keywords: [
        'pray',
        'namaz',
        'salah',
        'tashahhud',
        'dua',
        'sitting',
        'oturan'
      ],
    ),
    IslamicIconEntry(
      id: 'kowtow',
      label: 'Sujud (Prostration)',
      description: 'Person prostrating in Sujud during Salah.',
      category: IslamicIconCategory.prayerAndWorship,
      regularName: 'kowtow',
      solidName: 'solidKowtow',
      regular: FlutterIslamicIcons.kowtow,
      solid: FlutterIslamicIcons.solidKowtow,
      keywords: ['sujud', 'secde', 'kowtow', 'prostration', 'namaz', 'salah'],
    ),
    IslamicIconEntry(
      id: 'takbir',
      label: 'Takbir',
      description: 'Person raising hands in Takbirat al-Ihram.',
      category: IslamicIconCategory.prayerAndWorship,
      regularName: 'takbir',
      solidName: 'solidTakbir',
      regular: FlutterIslamicIcons.takbir,
      solid: FlutterIslamicIcons.solidTakbir,
      keywords: [
        'takbir',
        'tekbir',
        'allahu akbar',
        'namaz',
        'salah',
        'prayer'
      ],
    ),
    IslamicIconEntry(
      id: 'sajadah',
      label: 'Prayer Mat (Sajadah)',
      description: 'Islamic prayer rug with mihrab arch pattern.',
      category: IslamicIconCategory.prayerAndWorship,
      regularName: 'sajadah',
      solidName: 'solidSajadah',
      regular: FlutterIslamicIcons.sajadah,
      solid: FlutterIslamicIcons.solidSajadah,
      keywords: ['sajadah', 'seccade', 'prayer mat', 'rug', 'namaz'],
    ),
    IslamicIconEntry(
      id: 'wudhu',
      label: 'Wudhu (Ablution)',
      description: 'Washing hands under water tap for Wudhu ablution.',
      category: IslamicIconCategory.prayerAndWorship,
      regularName: 'wudhu',
      solidName: 'solidWudhu',
      regular: FlutterIslamicIcons.wudhu,
      solid: FlutterIslamicIcons.solidWudhu,
      keywords: ['wudhu', 'wudu', 'abdest', 'ablution', 'water', 'taharat'],
    ),
    IslamicIconEntry(
      id: 'qibla',
      label: 'Qibla Kaaba',
      description: 'Qibla direction indicator featuring the Kaaba.',
      category: IslamicIconCategory.prayerAndWorship,
      regularName: 'qibla',
      solidName: 'solidQibla',
      regular: FlutterIslamicIcons.qibla,
      solid: FlutterIslamicIcons.solidQibla,
      keywords: ['qibla', 'kible', 'kaaba', 'direction', 'compass', 'pusula'],
    ),
    IslamicIconEntry(
      id: 'qibla_2',
      label: 'Qibla Compass',
      description: 'Circular compass indicating the Qibla direction.',
      category: IslamicIconCategory.prayerAndWorship,
      regularName: 'qibla2',
      solidName: 'solidQibla2',
      regular: FlutterIslamicIcons.qibla2,
      solid: FlutterIslamicIcons.solidQibla2,
      keywords: ['qibla', 'kible', 'compass', 'pusula', 'direction'],
    ),
    IslamicIconEntry(
      id: 'quran',
      label: 'Quran Book',
      description: 'Closed Mushaf of the Noble Quran.',
      category: IslamicIconCategory.quranAndKnowledge,
      regularName: 'quran',
      solidName: 'solidQuran',
      regular: FlutterIslamicIcons.quran,
      solid: FlutterIslamicIcons.solidQuran,
      keywords: ['quran', 'kuran', 'mushaf', 'book', 'kitap', 'holy'],
    ),
    IslamicIconEntry(
      id: 'quran_2',
      label: 'Open Quran',
      description: 'Open Noble Quran resting on a stand.',
      category: IslamicIconCategory.quranAndKnowledge,
      regularName: 'quran2',
      solidName: 'solidQuran2',
      regular: FlutterIslamicIcons.quran2,
      solid: FlutterIslamicIcons.solidQuran2,
      keywords: [
        'quran',
        'kuran',
        'open',
        'reading',
        'tilawat',
        'tilavet',
        'mushaf'
      ],
    ),
    IslamicIconEntry(
      id: 'tasbih',
      label: 'Tasbih Beads',
      description: 'Circular prayer beads (Tasbih / Misbaha).',
      category: IslamicIconCategory.dhikrAndTasbih,
      regularName: 'tasbih',
      solidName: 'solidTasbih',
      regular: FlutterIslamicIcons.tasbih,
      solid: FlutterIslamicIcons.solidTasbih,
      keywords: ['tasbih', 'tesbih', 'dhikr', 'zikir', 'beads', 'misbaha'],
    ),
    IslamicIconEntry(
      id: 'tasbih_2',
      label: 'Tasbih Loop',
      description: 'Stylized prayer beads with tassel.',
      category: IslamicIconCategory.dhikrAndTasbih,
      regularName: 'tasbih2',
      solidName: 'solidTasbih2',
      regular: FlutterIslamicIcons.tasbih2,
      solid: FlutterIslamicIcons.solidTasbih2,
      keywords: ['tasbih', 'tesbih', 'dhikr', 'zikir', 'beads'],
    ),
    IslamicIconEntry(
      id: 'tasbih_3',
      label: 'Tasbih Pendant',
      description: 'Vertical hanging prayer beads with tassel.',
      category: IslamicIconCategory.dhikrAndTasbih,
      regularName: 'tasbih3',
      solidName: 'solidTasbih3',
      regular: FlutterIslamicIcons.tasbih3,
      solid: FlutterIslamicIcons.solidTasbih3,
      keywords: ['tasbih', 'tesbih', 'dhikr', 'zikir', 'beads'],
    ),
    IslamicIconEntry(
      id: 'tasbih_hand',
      label: 'Hand with Tasbih',
      description: 'Hand holding and counting prayer beads.',
      category: IslamicIconCategory.dhikrAndTasbih,
      regularName: 'tasbihHand',
      solidName: 'solidTasbihHand',
      regular: FlutterIslamicIcons.tasbihHand,
      solid: FlutterIslamicIcons.solidTasbihHand,
      keywords: ['tasbih', 'tesbih', 'hand', 'el', 'dhikr', 'zikir'],
    ),
    IslamicIconEntry(
      id: 'ramadan',
      label: 'Ramadan Crescent',
      description: 'Crescent moon with hanging Ramadan lantern and stars.',
      category: IslamicIconCategory.ramadanAndEid,
      regularName: 'ramadan',
      solidName: 'solidRamadan',
      regular: FlutterIslamicIcons.ramadan,
      solid: FlutterIslamicIcons.solidRamadan,
      keywords: [
        'ramadan',
        'ramazan',
        'crescent',
        'hilal',
        'lantern',
        'fasting'
      ],
    ),
    IslamicIconEntry(
      id: 'lantern',
      label: 'Crescent Lantern',
      description: 'Crescent moon illuminated by a hanging lantern.',
      category: IslamicIconCategory.ramadanAndEid,
      regularName: 'lantern',
      solidName: 'solidLantern',
      regular: FlutterIslamicIcons.lantern,
      solid: FlutterIslamicIcons.solidLantern,
      keywords: ['lantern', 'fener', 'fanous', 'ramadan', 'ramazan', 'light'],
    ),
    IslamicIconEntry(
      id: 'iftar',
      label: 'Iftar Time',
      description: 'Iftar countdown clock with cutlery.',
      category: IslamicIconCategory.ramadanAndEid,
      regularName: 'iftar',
      solidName: 'solidIftar',
      regular: FlutterIslamicIcons.iftar,
      solid: FlutterIslamicIcons.solidIftar,
      keywords: [
        'iftar',
        'ramadan',
        'ramazan',
        'time',
        'fasting',
        'oruc',
        'meal'
      ],
    ),
    IslamicIconEntry(
      id: 'drum',
      label: 'Ramadan Drum',
      description: 'Traditional Ramadan Suhoor drum with drumsticks.',
      category: IslamicIconCategory.ramadanAndEid,
      regularName: 'drum',
      solidName: 'solidDrum',
      regular: FlutterIslamicIcons.drum,
      solid: FlutterIslamicIcons.solidDrum,
      keywords: ['drum', 'davul', 'ramadan', 'ramazan', 'sahur', 'suhoor'],
    ),
    IslamicIconEntry(
      id: 'drum_2',
      label: 'Bedug Drum',
      description: 'Traditional Islamic Bedug / Ramadan drum.',
      category: IslamicIconCategory.ramadanAndEid,
      regularName: 'drum2',
      solidName: 'solidDrum2',
      regular: FlutterIslamicIcons.drum2,
      solid: FlutterIslamicIcons.solidDrum2,
      keywords: ['drum', 'davul', 'bedug', 'ramadan', 'ramazan'],
    ),
    IslamicIconEntry(
      id: 'crescent_moon',
      label: 'Crescent Mosque',
      description: 'Crescent moon cradling a mosque silhouette.',
      category: IslamicIconCategory.ramadanAndEid,
      regularName: 'crescentMoon',
      solidName: 'solidCrescentMoon',
      regular: FlutterIslamicIcons.crescentMoon,
      solid: FlutterIslamicIcons.solidCrescentMoon,
      keywords: ['crescent', 'hilal', 'moon', 'mosque', 'ramadan', 'eid'],
    ),
    IslamicIconEntry(
      id: 'calendar',
      label: 'Islamic Calendar',
      description: 'Hijri calendar marked with crescent and star.',
      category: IslamicIconCategory.ramadanAndEid,
      regularName: 'calendar',
      solidName: 'solidCalendar',
      regular: FlutterIslamicIcons.calendar,
      solid: FlutterIslamicIcons.solidCalendar,
      keywords: ['calendar', 'takvim', 'hijri', 'hicri', 'ramadan', 'date'],
    ),
    IslamicIconEntry(
      id: 'zakat',
      label: 'Zakat',
      description: 'Hand giving obligatory charity (Zakat).',
      category: IslamicIconCategory.charityAndHalal,
      regularName: 'zakat',
      solidName: 'solidZakat',
      regular: FlutterIslamicIcons.zakat,
      solid: FlutterIslamicIcons.solidZakat,
      keywords: ['zakat', 'zekat', 'charity', 'sadaqah', 'sadaka', 'donation'],
    ),
    IslamicIconEntry(
      id: 'hadji',
      label: 'Hajj Pilgrim',
      description: 'Pilgrim wearing Ihram garments for Hajj or Umrah.',
      category: IslamicIconCategory.hajjAndUmrah,
      regularName: 'hadji',
      solidName: 'solidHadji',
      regular: FlutterIslamicIcons.hadji,
      solid: FlutterIslamicIcons.solidHadji,
      keywords: [
        'hadji',
        'haci',
        'hajj',
        'hac',
        'umrah',
        'umre',
        'ihram',
        'pilgrim'
      ],
    ),
    IslamicIconEntry(
      id: 'muslim',
      label: 'Muslim Man',
      description: 'Muslim man wearing traditional skullcap (Kufi).',
      category: IslamicIconCategory.peopleAndCommunity,
      regularName: 'muslim',
      solidName: 'solidMuslim',
      regular: FlutterIslamicIcons.muslim,
      solid: FlutterIslamicIcons.solidMuslim,
      keywords: ['muslim', 'musluman', 'man', 'erkek', 'kufi', 'takke'],
    ),
    IslamicIconEntry(
      id: 'muslim_2',
      label: 'Muslim Avatar',
      description: 'Minimalist portrait of a Muslim man.',
      category: IslamicIconCategory.peopleAndCommunity,
      regularName: 'muslim2',
      solidName: 'solidMuslim2',
      regular: FlutterIslamicIcons.muslim2,
      solid: FlutterIslamicIcons.solidMuslim2,
      keywords: ['muslim', 'musluman', 'man', 'avatar', 'profile'],
    ),
    IslamicIconEntry(
      id: 'muslimah',
      label: 'Muslim Woman',
      description: 'Muslim woman wearing Hijab.',
      category: IslamicIconCategory.peopleAndCommunity,
      regularName: 'muslimah',
      solidName: 'solidMuslimah',
      regular: FlutterIslamicIcons.muslimah,
      solid: FlutterIslamicIcons.solidMuslimah,
      keywords: ['muslimah', 'woman', 'kadin', 'hijab', 'tesettur'],
    ),
    IslamicIconEntry(
      id: 'muslimah_2',
      label: 'Muslimah Avatar',
      description: 'Minimalist portrait of a Muslim woman.',
      category: IslamicIconCategory.peopleAndCommunity,
      regularName: 'muslimah2',
      solidName: 'solidMuslimah2',
      regular: FlutterIslamicIcons.muslimah2,
      solid: FlutterIslamicIcons.solidMuslimah2,
      keywords: ['muslimah', 'woman', 'kadin', 'hijab', 'avatar'],
    ),
    IslamicIconEntry(
      id: 'community',
      label: 'Ummah / Community',
      description: 'Group of Muslims standing together in unity.',
      category: IslamicIconCategory.peopleAndCommunity,
      regularName: 'community',
      solidName: 'solidCommunity',
      regular: FlutterIslamicIcons.community,
      solid: FlutterIslamicIcons.solidCommunity,
      keywords: ['community', 'ummah', 'ummet', 'cemaat', 'jamaah', 'people'],
    ),
    IslamicIconEntry(
      id: 'family',
      label: 'Muslim Family',
      description: 'Muslim parents and child together.',
      category: IslamicIconCategory.peopleAndCommunity,
      regularName: 'family',
      solidName: 'solidFamily',
      regular: FlutterIslamicIcons.family,
      solid: FlutterIslamicIcons.solidFamily,
      keywords: ['family', 'aile', 'muslim', 'parents', 'children'],
    ),
    IslamicIconEntry(
      id: 'location_muslim',
      label: 'Islamic Location',
      description: 'Map pin marked with crescent and star.',
      category: IslamicIconCategory.peopleAndCommunity,
      regularName: 'locationMuslim',
      solidName: 'solidLocationMuslim',
      regular: FlutterIslamicIcons.locationMuslim,
      solid: FlutterIslamicIcons.solidLocationMuslim,
      keywords: ['location', 'konum', 'pin', 'map', 'crescent', 'muslim'],
    ),
    IslamicIconEntry(
      id: 'allah',
      label: 'Allah Emblem',
      description:
          'Calligraphic name of Allah framed in an 8-pointed Islamic star.',
      category: IslamicIconCategory.symbolsAndCalligraphy,
      regularName: 'allah',
      solidName: 'solidAllah',
      regular: FlutterIslamicIcons.allah,
      solid: FlutterIslamicIcons.solidAllah,
      keywords: ['allah', 'calligraphy', 'hat', 'star', 'islam'],
    ),
    IslamicIconEntry(
      id: 'allah_text',
      label: 'Allah Calligraphy',
      description: 'Standalone Arabic calligraphy of the name Allah.',
      category: IslamicIconCategory.symbolsAndCalligraphy,
      regularName: 'allahText',
      solidName: 'solidAllahText',
      regular: FlutterIslamicIcons.allahText,
      solid: FlutterIslamicIcons.solidAllahText,
      keywords: ['allah', 'arabic', 'calligraphy', 'hat', 'text'],
    ),
    IslamicIconEntry(
      id: 'allah_99',
      label: '99 Names (Asma ul-Husna)',
      description: 'Emblem for the 99 Beautiful Names of Allah.',
      category: IslamicIconCategory.symbolsAndCalligraphy,
      regularName: 'allah99',
      solidName: 'solidAllah99',
      regular: FlutterIslamicIcons.allah99,
      solid: FlutterIslamicIcons.solidAllah99,
      keywords: ['99', 'allah', 'asmaul husna', 'esmaul husna', 'names'],
    ),
    IslamicIconEntry(
      id: 'mohammad',
      label: 'Prophet Muhammad (PBUH)',
      description:
          'Calligraphic name of Prophet Muhammad in an 8-pointed star.',
      category: IslamicIconCategory.symbolsAndCalligraphy,
      regularName: 'mohammad',
      solidName: 'solidMohammad',
      regular: FlutterIslamicIcons.mohammad,
      solid: FlutterIslamicIcons.solidMohammad,
      keywords: [
        'mohammad',
        'muhammad',
        'muhammed',
        'prophet',
        'peygamber',
        'rasul'
      ],
    ),
    IslamicIconEntry(
      id: 'islam',
      label: 'Crescent & Star',
      description: 'Iconic Islamic crescent moon and five-pointed star.',
      category: IslamicIconCategory.symbolsAndCalligraphy,
      regularName: 'islam',
      solidName: 'solidIslam',
      regular: FlutterIslamicIcons.islam,
      solid: FlutterIslamicIcons.solidIslam,
      keywords: ['islam', 'crescent', 'hilal', 'star', 'yildiz', 'symbol'],
    ),
    IslamicIconEntry(
      id: 'tawhid',
      label: 'Tawhid',
      description: 'Raised index finger symbolizing the Oneness of Allah.',
      category: IslamicIconCategory.symbolsAndCalligraphy,
      regularName: 'tawhid',
      solidName: 'solidTawhid',
      regular: FlutterIslamicIcons.tawhid,
      solid: FlutterIslamicIcons.solidTawhid,
      keywords: ['tawhid', 'tevhid', 'shahada', 'sehadet', 'oneness', 'finger'],
    ),
    IslamicIconEntry(
      id: 'cow',
      label: 'Cow (Qurban)',
      description: 'Cow head icon for Eid al-Adha / Qurban.',
      category: IslamicIconCategory.qurbanAndNature,
      regularName: 'cow',
      solidName: 'solidCow',
      regular: FlutterIslamicIcons.cow,
      solid: FlutterIslamicIcons.solidCow,
      keywords: ['cow', 'inek', 'qurban', 'kurban', 'eid al-adha', 'sacrifice'],
    ),
    IslamicIconEntry(
      id: 'sheep',
      label: 'Sheep (Qurban)',
      description: 'Sheep head icon for Eid al-Adha / Qurban.',
      category: IslamicIconCategory.qurbanAndNature,
      regularName: 'sheep',
      solidName: 'solidSheep',
      regular: FlutterIslamicIcons.sheep,
      solid: FlutterIslamicIcons.solidSheep,
      keywords: ['sheep', 'koyun', 'koc', 'qurban', 'kurban', 'eid al-adha'],
    ),
    IslamicIconEntry(
      id: 'masjid_nabawi',
      label: 'Masjid an-Nabawi',
      description:
          'The Prophet\'s Mosque in Madinah with the Green Dome and twin minarets.',
      category: IslamicIconCategory.sacredPlaces,
      regularName: 'masjidNabawi',
      solidName: 'solidMasjidNabawi',
      regular: FlutterIslamicIcons.masjidNabawi,
      solid: FlutterIslamicIcons.solidMasjidNabawi,
      keywords: [
        'masjid nabawi',
        'mescid-i nebevi',
        'madinah',
        'medine',
        'green dome',
        'mosque'
      ],
    ),
    IslamicIconEntry(
      id: 'al_aqsa',
      label: 'Masjid al-Aqsa',
      description: 'Dome of the Rock and Al-Aqsa Sanctuary in Jerusalem.',
      category: IslamicIconCategory.sacredPlaces,
      regularName: 'alAqsa',
      solidName: 'solidAlAqsa',
      regular: FlutterIslamicIcons.alAqsa,
      solid: FlutterIslamicIcons.solidAlAqsa,
      keywords: [
        'al aqsa',
        'mescid-i aksa',
        'kubbetus sahra',
        'jerusalem',
        'kudus',
        'dome of the rock'
      ],
    ),
    IslamicIconEntry(
      id: 'dome',
      label: 'Mosque Dome',
      description: 'Classic Islamic mosque dome topped with a crescent finial.',
      category: IslamicIconCategory.sacredPlaces,
      regularName: 'dome',
      solidName: 'solidDome',
      regular: FlutterIslamicIcons.dome,
      solid: FlutterIslamicIcons.solidDome,
      keywords: ['dome', 'kubbe', 'mosque', 'cami', 'architecture'],
    ),
    IslamicIconEntry(
      id: 'mihrab',
      label: 'Mihrab',
      description: 'Pointed Islamic prayer niche with hanging sanctuary lamp.',
      category: IslamicIconCategory.sacredPlaces,
      regularName: 'mihrab',
      solidName: 'solidMihrab',
      regular: FlutterIslamicIcons.mihrab,
      solid: FlutterIslamicIcons.solidMihrab,
      keywords: ['mihrab', 'mihrap', 'niche', 'qibla', 'mosque', 'lamp'],
    ),
    IslamicIconEntry(
      id: 'minbar',
      label: 'Minbar',
      description: 'Stepped mosque pulpit for Friday sermons (Khutbah).',
      category: IslamicIconCategory.sacredPlaces,
      regularName: 'minbar',
      solidName: 'solidMinbar',
      regular: FlutterIslamicIcons.minbar,
      solid: FlutterIslamicIcons.solidMinbar,
      keywords: [
        'minbar',
        'minber',
        'pulpit',
        'khutbah',
        'hutbe',
        'friday',
        'cuma'
      ],
    ),
    IslamicIconEntry(
      id: 'islamic_arch',
      label: 'Islamic Arch',
      description: 'Ornate pointed Moorish horseshoe archway.',
      category: IslamicIconCategory.sacredPlaces,
      regularName: 'islamicArch',
      solidName: 'solidIslamicArch',
      regular: FlutterIslamicIcons.islamicArch,
      solid: FlutterIslamicIcons.solidIslamicArch,
      keywords: [
        'arch',
        'kemer',
        'doorway',
        'moorish',
        'architecture',
        'islamic'
      ],
    ),
    IslamicIconEntry(
      id: 'maqam_ibrahim',
      label: 'Maqam Ibrahim',
      description: 'Domed shrine of Maqam Ibrahim near the Kaaba.',
      category: IslamicIconCategory.sacredPlaces,
      regularName: 'maqamIbrahim',
      solidName: 'solidMaqamIbrahim',
      regular: FlutterIslamicIcons.maqamIbrahim,
      solid: FlutterIslamicIcons.solidMaqamIbrahim,
      keywords: [
        'maqam ibrahim',
        'makam-i ibrahim',
        'kaaba',
        'mecca',
        'hajj',
        'umrah'
      ],
    ),
    IslamicIconEntry(
      id: 'crescent_finial',
      label: 'Crescent Finial (Alem)',
      description: 'Ornate crescent spire crowning a mosque dome.',
      category: IslamicIconCategory.sacredPlaces,
      regularName: 'crescentFinial',
      solidName: 'solidCrescentFinial',
      regular: FlutterIslamicIcons.crescentFinial,
      solid: FlutterIslamicIcons.solidCrescentFinial,
      keywords: [
        'alem',
        'finial',
        'spire',
        'crescent',
        'hilal',
        'dome',
        'mosque'
      ],
    ),
    IslamicIconEntry(
      id: 'grand_mosque',
      label: 'Grand Mosque',
      description: 'Grand multi-dome mosque facade with twin minarets.',
      category: IslamicIconCategory.sacredPlaces,
      regularName: 'grandMosque',
      solidName: 'solidGrandMosque',
      regular: FlutterIslamicIcons.grandMosque,
      solid: FlutterIslamicIcons.solidGrandMosque,
      keywords: ['grand mosque', 'ulu cami', 'masjid', 'architecture', 'dome'],
    ),
    IslamicIconEntry(
      id: 'mosque_door',
      label: 'Mosque Door',
      description: 'Double-leaf pointed arched mosque entrance gate.',
      category: IslamicIconCategory.sacredPlaces,
      regularName: 'mosqueDoor',
      solidName: 'solidMosqueDoor',
      regular: FlutterIslamicIcons.mosqueDoor,
      solid: FlutterIslamicIcons.solidMosqueDoor,
      keywords: ['door', 'kapi', 'gate', 'mosque', 'entrance', 'arch'],
    ),
    IslamicIconEntry(
      id: 'islamic_window',
      label: 'Islamic Window',
      description: 'Pointed mashrabiya window with geometric lattice.',
      category: IslamicIconCategory.sacredPlaces,
      regularName: 'islamicWindow',
      solidName: 'solidIslamicWindow',
      regular: FlutterIslamicIcons.islamicWindow,
      solid: FlutterIslamicIcons.solidIslamicWindow,
      keywords: ['window', 'pencere', 'mashrabiya', 'lattice', 'architecture'],
    ),
    IslamicIconEntry(
      id: 'qiyam',
      label: 'Qiyam (Standing)',
      description: 'Standing prayer posture with hands folded in Salah.',
      category: IslamicIconCategory.prayerAndWorship,
      regularName: 'qiyam',
      solidName: 'solidQiyam',
      regular: FlutterIslamicIcons.qiyam,
      solid: FlutterIslamicIcons.solidQiyam,
      keywords: ['qiyam', 'kiyam', 'standing', 'salah', 'namaz', 'prayer'],
    ),
    IslamicIconEntry(
      id: 'ruku',
      label: 'Ruku (Bowing)',
      description: 'Bowing prayer posture in Salah.',
      category: IslamicIconCategory.prayerAndWorship,
      regularName: 'ruku',
      solidName: 'solidRuku',
      regular: FlutterIslamicIcons.ruku,
      solid: FlutterIslamicIcons.solidRuku,
      keywords: ['ruku', 'bowing', 'salah', 'namaz', 'prayer'],
    ),
    IslamicIconEntry(
      id: 'adhan',
      label: 'Adhan (Call to Prayer)',
      description: 'Adhan speaker emitting sound waves for prayer call.',
      category: IslamicIconCategory.prayerAndWorship,
      regularName: 'adhan',
      solidName: 'solidAdhan',
      regular: FlutterIslamicIcons.adhan,
      solid: FlutterIslamicIcons.solidAdhan,
      keywords: [
        'adhan',
        'azan',
        'ezan',
        'call to prayer',
        'sound',
        'speaker',
        'audio'
      ],
    ),
    IslamicIconEntry(
      id: 'adhan_off',
      label: 'Adhan Muted',
      description: 'Silenced Adhan / muted prayer notification.',
      category: IslamicIconCategory.prayerAndWorship,
      regularName: 'adhanOff',
      solidName: 'solidAdhanOff',
      regular: FlutterIslamicIcons.adhanOff,
      solid: FlutterIslamicIcons.solidAdhanOff,
      keywords: ['adhan', 'azan', 'ezan', 'mute', 'silent', 'sessiz', 'off'],
    ),
    IslamicIconEntry(
      id: 'adhan_bell',
      label: 'Prayer Reminder',
      description: 'Notification bell with crescent for prayer time alerts.',
      category: IslamicIconCategory.prayerAndWorship,
      regularName: 'adhanBell',
      solidName: 'solidAdhanBell',
      regular: FlutterIslamicIcons.adhanBell,
      solid: FlutterIslamicIcons.solidAdhanBell,
      keywords: [
        'bell',
        'alarm',
        'reminder',
        'bildirim',
        'ezan',
        'vakit',
        'adhan'
      ],
    ),
    IslamicIconEntry(
      id: 'tayammum',
      label: 'Tayammum',
      description: 'Dry ablution with clean earth or stone.',
      category: IslamicIconCategory.prayerAndWorship,
      regularName: 'tayammum',
      solidName: 'solidTayammum',
      regular: FlutterIslamicIcons.tayammum,
      solid: FlutterIslamicIcons.solidTayammum,
      keywords: [
        'tayammum',
        'teyemmum',
        'ablution',
        'earth',
        'sand',
        'purification'
      ],
    ),
    IslamicIconEntry(
      id: 'ibrik',
      label: 'Ibrik (Ablution Ewer)',
      description: 'Traditional Islamic water pitcher for Wudhu ablution.',
      category: IslamicIconCategory.prayerAndWorship,
      regularName: 'ibrik',
      solidName: 'solidIbrik',
      regular: FlutterIslamicIcons.ibrik,
      solid: FlutterIslamicIcons.solidIbrik,
      keywords: ['ibrik', 'ewer', 'pitcher', 'wudhu', 'abdest', 'water'],
    ),
    IslamicIconEntry(
      id: 'miswak',
      label: 'Miswak',
      description: 'Traditional Sunnah Salvadora persica tooth-cleaning twig.',
      category: IslamicIconCategory.prayerAndWorship,
      regularName: 'miswak',
      solidName: 'solidMiswak',
      regular: FlutterIslamicIcons.miswak,
      solid: FlutterIslamicIcons.solidMiswak,
      keywords: ['miswak', 'misvak', 'siwak', 'sunnah', 'sunnet', 'hygiene'],
    ),
    IslamicIconEntry(
      id: 'itikaf',
      label: 'Itikaf',
      description: 'Spiritual seclusion and worship inside the mosque.',
      category: IslamicIconCategory.prayerAndWorship,
      regularName: 'itikaf',
      solidName: 'solidItikaf',
      regular: FlutterIslamicIcons.itikaf,
      solid: FlutterIslamicIcons.solidItikaf,
      keywords: ['itikaf', 'retreat', 'mosque', 'ramadan', 'worship'],
    ),
    IslamicIconEntry(
      id: 'friday_prayer',
      label: 'Friday Prayer (Jumu\'ah)',
      description:
          'Radiant mosque representing blessed Friday Jumu\'ah prayer.',
      category: IslamicIconCategory.prayerAndWorship,
      regularName: 'fridayPrayer',
      solidName: 'solidFridayPrayer',
      regular: FlutterIslamicIcons.fridayPrayer,
      solid: FlutterIslamicIcons.solidFridayPrayer,
      keywords: ['friday', 'cuma', 'jumuah', 'juma', 'mosque', 'khutbah'],
    ),
    IslamicIconEntry(
      id: 'dua_book',
      label: 'Dua Book',
      description: 'Pocket supplication and dhikr book (Hisnul Muslim).',
      category: IslamicIconCategory.prayerAndWorship,
      regularName: 'duaBook',
      solidName: 'solidDuaBook',
      regular: FlutterIslamicIcons.duaBook,
      solid: FlutterIslamicIcons.solidDuaBook,
      keywords: ['dua', 'book', 'hisnul muslim', 'supplication', 'kitap'],
    ),
    IslamicIconEntry(
      id: 'qibla_compass',
      label: 'Qibla Dial',
      description: 'Minimalist Qibla compass dial with directional needle.',
      category: IslamicIconCategory.prayerAndWorship,
      regularName: 'qiblaCompass',
      solidName: 'solidQiblaCompass',
      regular: FlutterIslamicIcons.qiblaCompass,
      solid: FlutterIslamicIcons.solidQiblaCompass,
      keywords: ['qibla', 'kible', 'compass', 'pusula', 'needle', 'direction'],
    ),
    IslamicIconEntry(
      id: 'qibla_arrow',
      label: 'Qibla Pointer',
      description: 'Navigation arrow pointing directly toward the Kaaba.',
      category: IslamicIconCategory.prayerAndWorship,
      regularName: 'qiblaArrow',
      solidName: 'solidQiblaArrow',
      regular: FlutterIslamicIcons.qiblaArrow,
      solid: FlutterIslamicIcons.solidQiblaArrow,
      keywords: [
        'qibla',
        'kible',
        'arrow',
        'ok',
        'kaaba',
        'navigation',
        'pointer'
      ],
    ),
    IslamicIconEntry(
      id: 'fajr',
      label: 'Fajr (Dawn)',
      description:
          'Fajr / Imsak prayer time showing first light of dawn beneath a fading crescent.',
      category: IslamicIconCategory.prayerTimes,
      regularName: 'fajr',
      solidName: 'solidFajr',
      regular: FlutterIslamicIcons.fajr,
      solid: FlutterIslamicIcons.solidFajr,
      keywords: ['fajr', 'imsak', 'sabah', 'dawn', 'prayer time', 'vakit'],
    ),
    IslamicIconEntry(
      id: 'shuruq',
      label: 'Shuruq (Sunrise)',
      description:
          'Sunrise / Shuruq / Ishraq time with sun rising over the horizon.',
      category: IslamicIconCategory.prayerTimes,
      regularName: 'shuruq',
      solidName: 'solidShuruq',
      regular: FlutterIslamicIcons.shuruq,
      solid: FlutterIslamicIcons.solidShuruq,
      keywords: [
        'shuruq',
        'gunes',
        'sunrise',
        'ishraq',
        'israk',
        'prayer time',
        'vakit'
      ],
    ),
    IslamicIconEntry(
      id: 'dhuhr',
      label: 'Dhuhr (Noon)',
      description:
          'Dhuhr midday prayer time represented by a radiant full sun.',
      category: IslamicIconCategory.prayerTimes,
      regularName: 'dhuhr',
      solidName: 'solidDhuhr',
      regular: FlutterIslamicIcons.dhuhr,
      solid: FlutterIslamicIcons.solidDhuhr,
      keywords: [
        'dhuhr',
        'ogle',
        'zuhr',
        'noon',
        'sun',
        'prayer time',
        'vakit'
      ],
    ),
    IslamicIconEntry(
      id: 'asr',
      label: 'Asr (Afternoon)',
      description:
          'Asr afternoon prayer time with mellow afternoon sun and cloud.',
      category: IslamicIconCategory.prayerTimes,
      regularName: 'asr',
      solidName: 'solidAsr',
      regular: FlutterIslamicIcons.asr,
      solid: FlutterIslamicIcons.solidAsr,
      keywords: ['asr', 'ikindi', 'afternoon', 'prayer time', 'vakit'],
    ),
    IslamicIconEntry(
      id: 'maghrib',
      label: 'Maghrib (Sunset)',
      description:
          'Maghrib sunset prayer time with descending sun over the horizon.',
      category: IslamicIconCategory.prayerTimes,
      regularName: 'maghrib',
      solidName: 'solidMaghrib',
      regular: FlutterIslamicIcons.maghrib,
      solid: FlutterIslamicIcons.solidMaghrib,
      keywords: ['maghrib', 'aksam', 'sunset', 'iftar', 'prayer time', 'vakit'],
    ),
    IslamicIconEntry(
      id: 'isha',
      label: 'Isha (Night)',
      description:
          'Isha night prayer time with crescent moon and twinkling stars.',
      category: IslamicIconCategory.prayerTimes,
      regularName: 'isha',
      solidName: 'solidIsha',
      regular: FlutterIslamicIcons.isha,
      solid: FlutterIslamicIcons.solidIsha,
      keywords: [
        'isha',
        'yatsi',
        'night',
        'gece',
        'moon',
        'prayer time',
        'vakit'
      ],
    ),
    IslamicIconEntry(
      id: 'tahajjud',
      label: 'Tahajjud (Night Prayer)',
      description: 'Voluntary late-night prayer (Tahajjud / Qiyam al-Layl).',
      category: IslamicIconCategory.prayerTimes,
      regularName: 'tahajjud',
      solidName: 'solidTahajjud',
      regular: FlutterIslamicIcons.tahajjud,
      solid: FlutterIslamicIcons.solidTahajjud,
      keywords: [
        'tahajjud',
        'teheccud',
        'qiyam al-layl',
        'night prayer',
        'midnight'
      ],
    ),
    IslamicIconEntry(
      id: 'prayer_clock',
      label: 'Prayer Clock',
      description:
          'Clock paired with an Islamic crescent for prayer schedules.',
      category: IslamicIconCategory.prayerTimes,
      regularName: 'prayerClock',
      solidName: 'solidPrayerClock',
      regular: FlutterIslamicIcons.prayerClock,
      solid: FlutterIslamicIcons.solidPrayerClock,
      keywords: [
        'clock',
        'saat',
        'prayer time',
        'vakit',
        'schedule',
        'countdown'
      ],
    ),
    IslamicIconEntry(
      id: 'hijri_calendar',
      label: 'Hijri Calendar',
      description: 'Hijri lunar calendar grid with crescent date marker.',
      category: IslamicIconCategory.prayerTimes,
      regularName: 'hijriCalendar',
      solidName: 'solidHijriCalendar',
      regular: FlutterIslamicIcons.hijriCalendar,
      solid: FlutterIslamicIcons.solidHijriCalendar,
      keywords: [
        'hijri',
        'hicri',
        'calendar',
        'takvim',
        'date',
        'month',
        'islamic year'
      ],
    ),
    IslamicIconEntry(
      id: 'lunar_phases',
      label: 'Lunar Phases',
      description:
          'Islamic lunar month phases from waxing crescent to full moon.',
      category: IslamicIconCategory.prayerTimes,
      regularName: 'lunarPhases',
      solidName: 'solidLunarPhases',
      regular: FlutterIslamicIcons.lunarPhases,
      solid: FlutterIslamicIcons.solidLunarPhases,
      keywords: [
        'lunar',
        'moon',
        'hilal',
        'phases',
        'ay',
        'hijri',
        'astronomy'
      ],
    ),
    IslamicIconEntry(
      id: 'quran_rehal',
      label: 'Quran on Rehal',
      description: 'Open Noble Quran resting on a wooden X-shaped Rehal stand.',
      category: IslamicIconCategory.quranAndKnowledge,
      regularName: 'quranRehal',
      solidName: 'solidQuranRehal',
      regular: FlutterIslamicIcons.quranRehal,
      solid: FlutterIslamicIcons.solidQuranRehal,
      keywords: [
        'quran',
        'kuran',
        'rehal',
        'rahle',
        'stand',
        'mushaf',
        'reading'
      ],
    ),
    IslamicIconEntry(
      id: 'quran_audio',
      label: 'Audio Quran',
      description:
          'Noble Quran with acoustic waves for audio recitation (Tilawah).',
      category: IslamicIconCategory.quranAndKnowledge,
      regularName: 'quranAudio',
      solidName: 'solidQuranAudio',
      regular: FlutterIslamicIcons.quranAudio,
      solid: FlutterIslamicIcons.solidQuranAudio,
      keywords: [
        'quran',
        'kuran',
        'audio',
        'sesli',
        'tilawah',
        'tilavet',
        'recitation',
        'mp3'
      ],
    ),
    IslamicIconEntry(
      id: 'quran_bookmark',
      label: 'Quran Bookmark',
      description:
          'Ribbon bookmark adorned with an 8-pointed Rub el-Hizb emblem.',
      category: IslamicIconCategory.quranAndKnowledge,
      regularName: 'quranBookmark',
      solidName: 'solidQuranBookmark',
      regular: FlutterIslamicIcons.quranBookmark,
      solid: FlutterIslamicIcons.solidQuranBookmark,
      keywords: ['bookmark', 'ayrac', 'quran', 'kuran', 'save', 'reading'],
    ),
    IslamicIconEntry(
      id: 'ayah_mark',
      label: 'Ayah Medallion',
      description:
          'Ornate 8-pointed Quranic verse-ending medallion (Ayet Gulu).',
      category: IslamicIconCategory.quranAndKnowledge,
      regularName: 'ayahMark',
      solidName: 'solidAyahMark',
      regular: FlutterIslamicIcons.ayahMark,
      solid: FlutterIslamicIcons.solidAyahMark,
      keywords: [
        'ayah',
        'ayet',
        'verse',
        'end',
        'quran',
        'ornament',
        'medallion'
      ],
    ),
    IslamicIconEntry(
      id: 'sajdah_mark',
      label: 'Sajdah Tilawah Mark',
      description: 'Traditional Quranic symbol marking a verse of prostration.',
      category: IslamicIconCategory.quranAndKnowledge,
      regularName: 'sajdahMark',
      solidName: 'solidSajdahMark',
      regular: FlutterIslamicIcons.sajdahMark,
      solid: FlutterIslamicIcons.solidSajdahMark,
      keywords: [
        'sajdah',
        'secde',
        'tilavet',
        'tilawah',
        'quran',
        'mark',
        'verse'
      ],
    ),
    IslamicIconEntry(
      id: 'hizb_mark',
      label: 'Rub el-Hizb',
      description: 'Classic 8-pointed Rub el-Hizb Quranic division symbol.',
      category: IslamicIconCategory.quranAndKnowledge,
      regularName: 'hizbMark',
      solidName: 'solidHizbMark',
      regular: FlutterIslamicIcons.hizbMark,
      solid: FlutterIslamicIcons.solidHizbMark,
      keywords: [
        'rub el hizb',
        'hizb',
        'juz',
        'cuz',
        'quran',
        'star',
        'geometric'
      ],
    ),
    IslamicIconEntry(
      id: 'hadith',
      label: 'Hadith Book',
      description: 'Hardcover Hadith and Sunnah collection volume.',
      category: IslamicIconCategory.quranAndKnowledge,
      regularName: 'hadith',
      solidName: 'solidHadith',
      regular: FlutterIslamicIcons.hadith,
      solid: FlutterIslamicIcons.solidHadith,
      keywords: [
        'hadith',
        'hadis',
        'sunnah',
        'sunnet',
        'book',
        'kitap',
        'bukhari',
        'muslim'
      ],
    ),
    IslamicIconEntry(
      id: 'islamic_scroll',
      label: 'Islamic Scroll',
      description: 'Classical parchment manuscript scroll (Ferman / Ijazah).',
      category: IslamicIconCategory.quranAndKnowledge,
      regularName: 'islamicScroll',
      solidName: 'solidIslamicScroll',
      regular: FlutterIslamicIcons.islamicScroll,
      solid: FlutterIslamicIcons.solidIslamicScroll,
      keywords: [
        'scroll',
        'ferman',
        'ijazah',
        'icazet',
        'manuscript',
        'knowledge',
        'ilim'
      ],
    ),
    IslamicIconEntry(
      id: 'qalam',
      label: 'Qalam & Inkwell',
      description:
          'Traditional bamboo Islamic calligraphy reed pen and inkwell.',
      category: IslamicIconCategory.quranAndKnowledge,
      regularName: 'qalam',
      solidName: 'solidQalam',
      regular: FlutterIslamicIcons.qalam,
      solid: FlutterIslamicIcons.solidQalam,
      keywords: [
        'qalam',
        'kalem',
        'calligraphy',
        'hat',
        'inkwell',
        'hokka',
        'knowledge'
      ],
    ),
    IslamicIconEntry(
      id: 'madrasa',
      label: 'Madrasa (Islamic Learning)',
      description:
          'Open book beneath a mosque dome representing Islamic scholarship.',
      category: IslamicIconCategory.quranAndKnowledge,
      regularName: 'madrasa',
      solidName: 'solidMadrasa',
      regular: FlutterIslamicIcons.madrasa,
      solid: FlutterIslamicIcons.solidMadrasa,
      keywords: [
        'madrasa',
        'medrese',
        'education',
        'egitim',
        'ilim',
        'knowledge',
        'school'
      ],
    ),
    IslamicIconEntry(
      id: 'tajweed',
      label: 'Tajweed (Recitation)',
      description:
          'Open Quran with rhythmic recitation waves for Tajweed study.',
      category: IslamicIconCategory.quranAndKnowledge,
      regularName: 'tajweed',
      solidName: 'solidTajweed',
      regular: FlutterIslamicIcons.tajweed,
      solid: FlutterIslamicIcons.solidTajweed,
      keywords: [
        'tajweed',
        'tecvid',
        'recitation',
        'kiraat',
        'quran',
        'audio',
        'voice'
      ],
    ),
    IslamicIconEntry(
      id: 'zikirmatik',
      label: 'Zikirmatik (Digital Counter)',
      description:
          'Digital finger tasbih counter with LCD display and count button.',
      category: IslamicIconCategory.dhikrAndTasbih,
      regularName: 'zikirmatik',
      solidName: 'solidZikirmatik',
      regular: FlutterIslamicIcons.zikirmatik,
      solid: FlutterIslamicIcons.solidZikirmatik,
      keywords: [
        'zikirmatik',
        'tasbih',
        'counter',
        'sayac',
        'dhikr',
        'zikir',
        'digital'
      ],
    ),
    IslamicIconEntry(
      id: 'dhikr_heart',
      label: 'Dhikr Heart',
      description:
          'Heart enclosing a crescent symbolizing tranquility through remembrance.',
      category: IslamicIconCategory.dhikrAndTasbih,
      regularName: 'dhikrHeart',
      solidName: 'solidDhikrHeart',
      regular: FlutterIslamicIcons.dhikrHeart,
      solid: FlutterIslamicIcons.solidDhikrHeart,
      keywords: ['dhikr', 'zikir', 'heart', 'kalp', 'peace', 'huzur', 'love'],
    ),
    IslamicIconEntry(
      id: 'dhikr_counter',
      label: 'Dhikr Cycle Counter',
      description:
          'Circular dhikr repetition ring enclosing a crescent and star.',
      category: IslamicIconCategory.dhikrAndTasbih,
      regularName: 'dhikrCounter',
      solidName: 'solidDhikrCounter',
      regular: FlutterIslamicIcons.dhikrCounter,
      solid: FlutterIslamicIcons.solidDhikrCounter,
      keywords: [
        'dhikr',
        'zikir',
        'counter',
        'cycle',
        'repeat',
        '33',
        'tasbih'
      ],
    ),
    IslamicIconEntry(
      id: 'dua_hands_heart',
      label: 'Heartfelt Dua',
      description: 'Cupped supplication hands cradling a glowing heart.',
      category: IslamicIconCategory.dhikrAndTasbih,
      regularName: 'duaHandsHeart',
      solidName: 'solidDuaHandsHeart',
      regular: FlutterIslamicIcons.duaHandsHeart,
      solid: FlutterIslamicIcons.solidDuaHandsHeart,
      keywords: [
        'dua',
        'hands',
        'heart',
        'charity',
        'sincerity',
        'ihlas',
        'supplication'
      ],
    ),
    IslamicIconEntry(
      id: 'fanous',
      label: 'Fanous Lantern',
      description:
          'Standalone ornate Moroccan/Egyptian Ramadan Fanous lantern.',
      category: IslamicIconCategory.ramadanAndEid,
      regularName: 'fanous',
      solidName: 'solidFanous',
      regular: FlutterIslamicIcons.fanous,
      solid: FlutterIslamicIcons.solidFanous,
      keywords: [
        'fanous',
        'fanus',
        'fener',
        'lantern',
        'ramadan',
        'ramazan',
        'light'
      ],
    ),
    IslamicIconEntry(
      id: 'oil_lamp',
      label: 'Kandil Oil Lamp',
      description:
          'Traditional hanging Islamic oil lamp symbolizing blessed Kandil nights.',
      category: IslamicIconCategory.ramadanAndEid,
      regularName: 'oilLamp',
      solidName: 'solidOilLamp',
      regular: FlutterIslamicIcons.oilLamp,
      solid: FlutterIslamicIcons.solidOilLamp,
      keywords: [
        'kandil',
        'oil lamp',
        'mirac',
        'berat',
        'regaip',
        'mevlid',
        'light',
        'lamp'
      ],
    ),
    IslamicIconEntry(
      id: 'dates',
      label: 'Dates (Hurma)',
      description: 'Cluster of sweet Ramadan dates on a palm branch.',
      category: IslamicIconCategory.ramadanAndEid,
      regularName: 'dates',
      solidName: 'solidDates',
      regular: FlutterIslamicIcons.dates,
      solid: FlutterIslamicIcons.solidDates,
      keywords: [
        'dates',
        'hurma',
        'tamr',
        'iftar',
        'ramadan',
        'sunnah',
        'food'
      ],
    ),
    IslamicIconEntry(
      id: 'suhoor',
      label: 'Suhoor Meal',
      description: 'Pre-dawn steaming meal bowl beneath the Ramadan crescent.',
      category: IslamicIconCategory.ramadanAndEid,
      regularName: 'suhoor',
      solidName: 'solidSuhoor',
      regular: FlutterIslamicIcons.suhoor,
      solid: FlutterIslamicIcons.solidSuhoor,
      keywords: [
        'suhoor',
        'sahur',
        'ramadan',
        'ramazan',
        'meal',
        'pre-dawn',
        'fasting'
      ],
    ),
    IslamicIconEntry(
      id: 'iftar_meal',
      label: 'Iftar Meal',
      description:
          'Dates bowl and water cup for breaking the daily fast at Iftar.',
      category: IslamicIconCategory.ramadanAndEid,
      regularName: 'iftarMeal',
      solidName: 'solidIftarMeal',
      regular: FlutterIslamicIcons.iftarMeal,
      solid: FlutterIslamicIcons.solidIftarMeal,
      keywords: [
        'iftar',
        'meal',
        'yemek',
        'dates',
        'water',
        'ramadan',
        'fasting'
      ],
    ),
    IslamicIconEntry(
      id: 'laylatul_qadr',
      label: 'Laylatul Qadr',
      description:
          'Night of Power with descending celestial rays beneath a crescent.',
      category: IslamicIconCategory.ramadanAndEid,
      regularName: 'laylatulQadr',
      solidName: 'solidLaylatulQadr',
      regular: FlutterIslamicIcons.laylatulQadr,
      solid: FlutterIslamicIcons.solidLaylatulQadr,
      keywords: [
        'laylatul qadr',
        'kadir gecesi',
        'night of power',
        'ramadan',
        'blessed night'
      ],
    ),
    IslamicIconEntry(
      id: 'eid_gift',
      label: 'Eid Gift',
      description: 'Wrapped holiday gift box for Eid al-Fitr and Eid al-Adha.',
      category: IslamicIconCategory.ramadanAndEid,
      regularName: 'eidGift',
      solidName: 'solidEidGift',
      regular: FlutterIslamicIcons.eidGift,
      solid: FlutterIslamicIcons.solidEidGift,
      keywords: [
        'eid',
        'bayram',
        'gift',
        'hediye',
        'eid mubarak',
        'celebration'
      ],
    ),
    IslamicIconEntry(
      id: 'eid_banner',
      label: 'Eid Banner (Mahya)',
      description:
          'Festive Eid and Ramadan bunting garland with hanging crescent.',
      category: IslamicIconCategory.ramadanAndEid,
      regularName: 'eidBanner',
      solidName: 'solidEidBanner',
      regular: FlutterIslamicIcons.eidBanner,
      solid: FlutterIslamicIcons.solidEidBanner,
      keywords: [
        'eid',
        'bayram',
        'mahya',
        'banner',
        'garland',
        'decoration',
        'ramadan'
      ],
    ),
    IslamicIconEntry(
      id: 'ketupat',
      label: 'Ketupat',
      description: 'Traditional woven palm-leaf diamond Eid al-Fitr symbol.',
      category: IslamicIconCategory.ramadanAndEid,
      regularName: 'ketupat',
      solidName: 'solidKetupat',
      regular: FlutterIslamicIcons.ketupat,
      solid: FlutterIslamicIcons.solidKetupat,
      keywords: [
        'ketupat',
        'eid',
        'eid al-fitr',
        'lebaran',
        'ramadan',
        'bayram'
      ],
    ),
    IslamicIconEntry(
      id: 'cannon',
      label: 'Ramadan Cannon',
      description: 'Traditional Iftar announcement cannon (Ramazan Topu).',
      category: IslamicIconCategory.ramadanAndEid,
      regularName: 'cannon',
      solidName: 'solidCannon',
      regular: FlutterIslamicIcons.cannon,
      solid: FlutterIslamicIcons.solidCannon,
      keywords: [
        'cannon',
        'top',
        'ramazan topu',
        'iftar',
        'ramadan',
        'tradition'
      ],
    ),
    IslamicIconEntry(
      id: 'hilal_sighting',
      label: 'Hilal Sighting',
      description: 'Telescope observing the new Hijri crescent moon.',
      category: IslamicIconCategory.ramadanAndEid,
      regularName: 'hilalSighting',
      solidName: 'solidHilalSighting',
      regular: FlutterIslamicIcons.hilalSighting,
      solid: FlutterIslamicIcons.solidHilalSighting,
      keywords: [
        'hilal',
        'crescent',
        'sighting',
        'gozetleme',
        'telescope',
        'ramadan',
        'shawwal'
      ],
    ),
    IslamicIconEntry(
      id: 'fasting',
      label: 'Fasting (Sawm)',
      description:
          'Hourglass adorned with a crescent representing daily fasting hours.',
      category: IslamicIconCategory.ramadanAndEid,
      regularName: 'fasting',
      solidName: 'solidFasting',
      regular: FlutterIslamicIcons.fasting,
      solid: FlutterIslamicIcons.solidFasting,
      keywords: [
        'fasting',
        'sawm',
        'oruc',
        'ramadan',
        'ramazan',
        'hourglass',
        'countdown'
      ],
    ),
    IslamicIconEntry(
      id: 'sadaqah',
      label: 'Sadaqah (Charity)',
      description: 'Open hand offering voluntary charity coin.',
      category: IslamicIconCategory.charityAndHalal,
      regularName: 'sadaqah',
      solidName: 'solidSadaqah',
      regular: FlutterIslamicIcons.sadaqah,
      solid: FlutterIslamicIcons.solidSadaqah,
      keywords: [
        'sadaqah',
        'sadaka',
        'charity',
        'infak',
        'giving',
        'coin',
        'donation'
      ],
    ),
    IslamicIconEntry(
      id: 'sadaqah_box',
      label: 'Charity Box',
      description:
          'Donation collection box with coin slot and crescent emblem.',
      category: IslamicIconCategory.charityAndHalal,
      regularName: 'sadaqahBox',
      solidName: 'solidSadaqahBox',
      regular: FlutterIslamicIcons.sadaqahBox,
      solid: FlutterIslamicIcons.solidSadaqahBox,
      keywords: [
        'sadaqah',
        'sadaka kutusu',
        'donation',
        'box',
        'charity',
        'bagis'
      ],
    ),
    IslamicIconEntry(
      id: 'zakat_calculator',
      label: 'Zakat Calculator',
      description: 'Calculator for computing annual Zakat obligations.',
      category: IslamicIconCategory.charityAndHalal,
      regularName: 'zakatCalculator',
      solidName: 'solidZakatCalculator',
      regular: FlutterIslamicIcons.zakatCalculator,
      solid: FlutterIslamicIcons.solidZakatCalculator,
      keywords: [
        'zakat',
        'zekat',
        'calculator',
        'hesaplayici',
        'nisab',
        'finance'
      ],
    ),
    IslamicIconEntry(
      id: 'fitrah',
      label: 'Zakat al-Fitr (Fitrah)',
      description:
          'Overflowing bowl of grain and wheat representing Fitrah charity.',
      category: IslamicIconCategory.charityAndHalal,
      regularName: 'fitrah',
      solidName: 'solidFitrah',
      regular: FlutterIslamicIcons.fitrah,
      solid: FlutterIslamicIcons.solidFitrah,
      keywords: [
        'fitrah',
        'fitre',
        'zakat al-fitr',
        'grain',
        'wheat',
        'ramadan',
        'charity'
      ],
    ),
    IslamicIconEntry(
      id: 'waqf',
      label: 'Waqf (Endowment)',
      description:
          'Caring hands cradling a mosque representing charitable Waqf.',
      category: IslamicIconCategory.charityAndHalal,
      regularName: 'waqf',
      solidName: 'solidWaqf',
      regular: FlutterIslamicIcons.waqf,
      solid: FlutterIslamicIcons.solidWaqf,
      keywords: [
        'waqf',
        'vakif',
        'endowment',
        'mosque',
        'charity',
        'foundation'
      ],
    ),
    IslamicIconEntry(
      id: 'halal_badge',
      label: 'Halal Certified',
      description: 'Scalloped certification seal verifying Halal compliance.',
      category: IslamicIconCategory.charityAndHalal,
      regularName: 'halalBadge',
      solidName: 'solidHalalBadge',
      regular: FlutterIslamicIcons.halalBadge,
      solid: FlutterIslamicIcons.solidHalalBadge,
      keywords: [
        'halal',
        'helal',
        'certified',
        'badge',
        'seal',
        'sertifika',
        'verified'
      ],
    ),
    IslamicIconEntry(
      id: 'halal_food',
      label: 'Halal Food',
      description: 'Covered dining platter marked as Halal-compliant food.',
      category: IslamicIconCategory.charityAndHalal,
      regularName: 'halalFood',
      solidName: 'solidHalalFood',
      regular: FlutterIslamicIcons.halalFood,
      solid: FlutterIslamicIcons.solidHalalFood,
      keywords: [
        'halal',
        'helal',
        'food',
        'gida',
        'restaurant',
        'dining',
        'meal'
      ],
    ),
    IslamicIconEntry(
      id: 'no_alcohol',
      label: 'Alcohol-Free (Haram Warning)',
      description:
          'Prohibited wine glass indicating alcohol-free / Halal dietary standard.',
      category: IslamicIconCategory.charityAndHalal,
      regularName: 'noAlcohol',
      solidName: 'solidNoAlcohol',
      regular: FlutterIslamicIcons.noAlcohol,
      solid: FlutterIslamicIcons.solidNoAlcohol,
      keywords: [
        'haram',
        'no alcohol',
        'alkolsuz',
        'halal',
        'scanner',
        'prohibited'
      ],
    ),
    IslamicIconEntry(
      id: 'islamic_scale',
      label: 'Mizan (Justice Scale)',
      description:
          'Balanced scales symbolizing Islamic justice, ethics, and fair finance.',
      category: IslamicIconCategory.charityAndHalal,
      regularName: 'islamicScale',
      solidName: 'solidIslamicScale',
      regular: FlutterIslamicIcons.islamicScale,
      solid: FlutterIslamicIcons.solidIslamicScale,
      keywords: [
        'mizan',
        'scale',
        'adalet',
        'justice',
        'balance',
        'fiqh',
        'islamic finance'
      ],
    ),
    IslamicIconEntry(
      id: 'tawaf',
      label: 'Tawaf (Circumambulation)',
      description:
          'Kaaba encircled by counter-clockwise Tawaf movement arrows.',
      category: IslamicIconCategory.hajjAndUmrah,
      regularName: 'tawaf',
      solidName: 'solidTawaf',
      regular: FlutterIslamicIcons.tawaf,
      solid: FlutterIslamicIcons.solidTawaf,
      keywords: [
        'tawaf',
        'tavaf',
        'kaaba',
        'hajj',
        'umrah',
        'circumambulation',
        'mecca'
      ],
    ),
    IslamicIconEntry(
      id: 'safa_marwa',
      label: 'Safa & Marwa (Sa\'i)',
      description:
          'Twin hills of Safa and Marwa with bidirectional Sa\'i path arrow.',
      category: IslamicIconCategory.hajjAndUmrah,
      regularName: 'safaMarwa',
      solidName: 'solidSafaMarwa',
      regular: FlutterIslamicIcons.safaMarwa,
      solid: FlutterIslamicIcons.solidSafaMarwa,
      keywords: ['safa', 'marwa', 'merve', 'sai', 'hajj', 'umrah', 'mecca'],
    ),
    IslamicIconEntry(
      id: 'arafat',
      label: 'Mount Arafat',
      description:
          'Jabal al-Rahmah at Mount Arafat crowned by its summit pillar.',
      category: IslamicIconCategory.hajjAndUmrah,
      regularName: 'arafat',
      solidName: 'solidArafat',
      regular: FlutterIslamicIcons.arafat,
      solid: FlutterIslamicIcons.solidArafat,
      keywords: [
        'arafat',
        'jabal al-rahmah',
        'cebel-i rahme',
        'hajj',
        'wuquf',
        'vakfe'
      ],
    ),
    IslamicIconEntry(
      id: 'jamarat',
      label: 'Jamarat',
      description: 'Stoning of the Jamarat pillar ritual during Hajj.',
      category: IslamicIconCategory.hajjAndUmrah,
      regularName: 'jamarat',
      solidName: 'solidJamarat',
      regular: FlutterIslamicIcons.jamarat,
      solid: FlutterIslamicIcons.solidJamarat,
      keywords: [
        'jamarat',
        'cemerat',
        'seytan taslama',
        'stoning',
        'hajj',
        'mina'
      ],
    ),
    IslamicIconEntry(
      id: 'tent_mina',
      label: 'Mina Tents',
      description: 'Iconic pilgrims\' tents in the valley of Mina during Hajj.',
      category: IslamicIconCategory.hajjAndUmrah,
      regularName: 'tentMina',
      solidName: 'solidTentMina',
      regular: FlutterIslamicIcons.tentMina,
      solid: FlutterIslamicIcons.solidTentMina,
      keywords: ['mina', 'tent', 'cadir', 'hajj', 'hac', 'camp', 'pilgrims'],
    ),
    IslamicIconEntry(
      id: 'zamzam',
      label: 'Zamzam Water',
      description:
          'Pure sacred Zamzam water droplet with shimmering wave and sparkle.',
      category: IslamicIconCategory.hajjAndUmrah,
      regularName: 'zamzam',
      solidName: 'solidZamzam',
      regular: FlutterIslamicIcons.zamzam,
      solid: FlutterIslamicIcons.solidZamzam,
      keywords: ['zamzam', 'zemzem', 'water', 'su', 'mecca', 'hajj', 'umrah'],
    ),
    IslamicIconEntry(
      id: 'ihram',
      label: 'Ihram Garments',
      description:
          'Neatly folded white Ihram pilgrim garments for Hajj and Umrah.',
      category: IslamicIconCategory.hajjAndUmrah,
      regularName: 'ihram',
      solidName: 'solidIhram',
      regular: FlutterIslamicIcons.ihram,
      solid: FlutterIslamicIcons.solidIhram,
      keywords: [
        'ihram',
        'garment',
        'hajj',
        'umrah',
        'hac',
        'umre',
        'clothing'
      ],
    ),
    IslamicIconEntry(
      id: 'kufi',
      label: 'Kufi (Prayer Cap)',
      description:
          'Traditional embroidered Islamic prayer skullcap (Takke / Kufi).',
      category: IslamicIconCategory.peopleAndCommunity,
      regularName: 'kufi',
      solidName: 'solidKufi',
      regular: FlutterIslamicIcons.kufi,
      solid: FlutterIslamicIcons.solidKufi,
      keywords: ['kufi', 'takke', 'taqiyah', 'peci', 'cap', 'prayer', 'sunnah'],
    ),
    IslamicIconEntry(
      id: 'nikah',
      label: 'Nikah (Islamic Marriage)',
      description: 'Intertwined wedding bands crowned by a crescent moon.',
      category: IslamicIconCategory.peopleAndCommunity,
      regularName: 'nikah',
      solidName: 'solidNikah',
      regular: FlutterIslamicIcons.nikah,
      solid: FlutterIslamicIcons.solidNikah,
      keywords: ['nikah', 'marriage', 'evlilik', 'wedding', 'rings', 'family'],
    ),
    IslamicIconEntry(
      id: 'janazah',
      label: 'Janazah / Memorial',
      description:
          'Serene arched Islamic memorial stone bearing a crescent moon.',
      category: IslamicIconCategory.peopleAndCommunity,
      regularName: 'janazah',
      solidName: 'solidJanazah',
      regular: FlutterIslamicIcons.janazah,
      solid: FlutterIslamicIcons.solidJanazah,
      keywords: [
        'janazah',
        'cenaze',
        'rahmet',
        'memorial',
        'grave',
        'funeral',
        'dua'
      ],
    ),
    IslamicIconEntry(
      id: 'islamic_star',
      label: 'Seljuk 8-Pointed Star',
      description: 'Clean geometric 8-pointed Islamic / Seljuk star.',
      category: IslamicIconCategory.symbolsAndCalligraphy,
      regularName: 'islamicStar',
      solidName: 'solidIslamicStar',
      regular: FlutterIslamicIcons.islamicStar,
      solid: FlutterIslamicIcons.solidIslamicStar,
      keywords: [
        'star',
        'yildiz',
        'seljuk',
        'selcuklu',
        'islamic',
        'geometry',
        'octagon'
      ],
    ),
    IslamicIconEntry(
      id: 'islamic_pattern',
      label: 'Islamic Girih Pattern',
      description:
          'Traditional 8-fold Islamic geometric girih rosette medallion.',
      category: IslamicIconCategory.symbolsAndCalligraphy,
      regularName: 'islamicPattern',
      solidName: 'solidIslamicPattern',
      regular: FlutterIslamicIcons.islamicPattern,
      solid: FlutterIslamicIcons.solidIslamicPattern,
      keywords: [
        'pattern',
        'desen',
        'girih',
        'geometry',
        'rosette',
        'art',
        'arabesque'
      ],
    ),
    IslamicIconEntry(
      id: 'crescent',
      label: 'Hilal Crescent',
      description: 'Minimalist standalone Islamic crescent moon.',
      category: IslamicIconCategory.symbolsAndCalligraphy,
      regularName: 'crescent',
      solidName: 'solidCrescent',
      regular: FlutterIslamicIcons.crescent,
      solid: FlutterIslamicIcons.solidCrescent,
      keywords: ['crescent', 'hilal', 'moon', 'ay', 'ramadan', 'islam'],
    ),
    IslamicIconEntry(
      id: 'crescent_stars',
      label: 'Crescent & Stars',
      description: 'Crescent moon surrounded by twinkling night stars.',
      category: IslamicIconCategory.symbolsAndCalligraphy,
      regularName: 'crescentStars',
      solidName: 'solidCrescentStars',
      regular: FlutterIslamicIcons.crescentStars,
      solid: FlutterIslamicIcons.solidCrescentStars,
      keywords: [
        'crescent',
        'hilal',
        'stars',
        'yildizlar',
        'night',
        'ramadan',
        'eid'
      ],
    ),
    IslamicIconEntry(
      id: 'oud',
      label: 'Oud Incense Burner',
      description:
          'Traditional Arabian Mabkhara incense burner with rising fragrant smoke.',
      category: IslamicIconCategory.symbolsAndCalligraphy,
      regularName: 'oud',
      solidName: 'solidOud',
      regular: FlutterIslamicIcons.oud,
      solid: FlutterIslamicIcons.solidOud,
      keywords: [
        'oud',
        'buhurdan',
        'mabkhara',
        'bakhoor',
        'incense',
        'fragrance',
        'mosque'
      ],
    ),
    IslamicIconEntry(
      id: 'attar',
      label: 'Attar Perfume (Misk)',
      description:
          'Ornate alcohol-free Islamic perfume flacon (Misk-i Amber / Attar).',
      category: IslamicIconCategory.symbolsAndCalligraphy,
      regularName: 'attar',
      solidName: 'solidAttar',
      regular: FlutterIslamicIcons.attar,
      solid: FlutterIslamicIcons.solidAttar,
      keywords: [
        'attar',
        'misk',
        'esans',
        'perfume',
        'fragrance',
        'sunnah',
        'friday'
      ],
    ),
    IslamicIconEntry(
      id: 'camel',
      label: 'Camel',
      description:
          'Arabian dromedary camel for Qurban, Hijrah, and Islamic heritage.',
      category: IslamicIconCategory.qurbanAndNature,
      regularName: 'camel',
      solidName: 'solidCamel',
      regular: FlutterIslamicIcons.camel,
      solid: FlutterIslamicIcons.solidCamel,
      keywords: [
        'camel',
        'deve',
        'qurban',
        'kurban',
        'hijrah',
        'animal',
        'desert'
      ],
    ),
    IslamicIconEntry(
      id: 'goat',
      label: 'Goat (Qurban)',
      description: 'Goat head icon for Eid al-Adha / Qurban.',
      category: IslamicIconCategory.qurbanAndNature,
      regularName: 'goat',
      solidName: 'solidGoat',
      regular: FlutterIslamicIcons.goat,
      solid: FlutterIslamicIcons.solidGoat,
      keywords: ['goat', 'keci', 'qurban', 'kurban', 'eid al-adha', 'animal'],
    ),
    IslamicIconEntry(
      id: 'palm_tree',
      label: 'Date Palm Tree',
      description:
          'Date palm tree with arching fronds and hanging date clusters.',
      category: IslamicIconCategory.qurbanAndNature,
      regularName: 'palmTree',
      solidName: 'solidPalmTree',
      regular: FlutterIslamicIcons.palmTree,
      solid: FlutterIslamicIcons.solidPalmTree,
      keywords: [
        'palm',
        'hurma agaci',
        'tree',
        'dates',
        'nature',
        'madinah',
        'oasis'
      ],
    ),
    IslamicIconEntry(
      id: 'dome_of_the_rock',
      label: 'Dome of the Rock',
      description: 'Qubbat al-Sakhrah (Dome of the Rock) shrine in Jerusalem.',
      category: IslamicIconCategory.sacredPlaces,
      regularName: 'domeOfTheRock',
      solidName: 'solidDomeOfTheRock',
      regular: FlutterIslamicIcons.domeOfTheRock,
      solid: FlutterIslamicIcons.solidDomeOfTheRock,
      keywords: [
        'dome of the rock',
        'kubbetus sahra',
        'jerusalem',
        'kudus',
        'quds',
        'al-aqsa'
      ],
    ),
    IslamicIconEntry(
      id: 'masjid_al_haram',
      label: 'Masjid al-Haram',
      description:
          'The Sacred Mosque in Mecca featuring the Kaaba and twin minarets.',
      category: IslamicIconCategory.sacredPlaces,
      regularName: 'masjidAlHaram',
      solidName: 'solidMasjidAlHaram',
      regular: FlutterIslamicIcons.masjidAlHaram,
      solid: FlutterIslamicIcons.solidMasjidAlHaram,
      keywords: [
        'masjid al haram',
        'mescid-i haram',
        'mecca',
        'mekke',
        'kaaba',
        'kabe',
        'haram'
      ],
    ),
    IslamicIconEntry(
      id: 'tashahhud',
      label: 'Tashahhud',
      description:
          'Sitting posture with raised finger during Tashahhud in Salah.',
      category: IslamicIconCategory.prayerAndWorship,
      regularName: 'tashahhud',
      solidName: 'solidTashahhud',
      regular: FlutterIslamicIcons.tashahhud,
      solid: FlutterIslamicIcons.solidTashahhud,
      keywords: [
        'tashahhud',
        'tesehhud',
        'tahiyyat',
        'sitting',
        'salah',
        'namaz'
      ],
    ),
    IslamicIconEntry(
      id: 'taslim',
      label: 'Taslim (Salam)',
      description: 'Turning head right and left to conclude Salah with Salam.',
      category: IslamicIconCategory.prayerAndWorship,
      regularName: 'taslim',
      solidName: 'solidTaslim',
      regular: FlutterIslamicIcons.taslim,
      solid: FlutterIslamicIcons.solidTaslim,
      keywords: ['taslim', 'selam', 'salam', 'salah', 'namaz', 'end prayer'],
    ),
    IslamicIconEntry(
      id: 'iqama',
      label: 'Iqama (Congregation)',
      description:
          'Congregation aligned in rows for the call to commence Salah.',
      category: IslamicIconCategory.prayerAndWorship,
      regularName: 'iqama',
      solidName: 'solidIqama',
      regular: FlutterIslamicIcons.iqama,
      solid: FlutterIslamicIcons.solidIqama,
      keywords: [
        'iqama',
        'kamet',
        'ikamet',
        'congregation',
        'cemaat',
        'salah',
        'namaz'
      ],
    ),
    IslamicIconEntry(
      id: 'tarawih',
      label: 'Tarawih Prayer',
      description:
          'Standing in nightly Ramadan Tarawih prayer beneath the crescent.',
      category: IslamicIconCategory.prayerAndWorship,
      regularName: 'tarawih',
      solidName: 'solidTarawih',
      regular: FlutterIslamicIcons.tarawih,
      solid: FlutterIslamicIcons.solidTarawih,
      keywords: [
        'tarawih',
        'teravih',
        'ramadan',
        'ramazan',
        'night prayer',
        'namaz'
      ],
    ),
    IslamicIconEntry(
      id: 'khutbah',
      label: 'Khutbah (Sermon)',
      description: 'Imam delivering the Friday or Eid sermon from the pulpit.',
      category: IslamicIconCategory.prayerAndWorship,
      regularName: 'khutbah',
      solidName: 'solidKhutbah',
      regular: FlutterIslamicIcons.khutbah,
      solid: FlutterIslamicIcons.solidKhutbah,
      keywords: [
        'khutbah',
        'hutbe',
        'sermon',
        'imam',
        'friday',
        'cuma',
        'minbar'
      ],
    ),
    IslamicIconEntry(
      id: 'prayer_tracker',
      label: 'Prayer Tracker',
      description: 'Mihrab checkmark icon for daily Salah habit tracking.',
      category: IslamicIconCategory.prayerAndWorship,
      regularName: 'prayerTracker',
      solidName: 'solidPrayerTracker',
      regular: FlutterIslamicIcons.prayerTracker,
      solid: FlutterIslamicIcons.solidPrayerTracker,
      keywords: [
        'tracker',
        'namaz takibi',
        'check',
        'completed',
        'salah',
        'habit'
      ],
    ),
    IslamicIconEntry(
      id: 'qada_prayer',
      label: 'Qada Prayer',
      description: 'Making up missed obligatory prayers (Kaza Namazı).',
      category: IslamicIconCategory.prayerAndWorship,
      regularName: 'qadaPrayer',
      solidName: 'solidQadaPrayer',
      regular: FlutterIslamicIcons.qadaPrayer,
      solid: FlutterIslamicIcons.solidQadaPrayer,
      keywords: [
        'qada',
        'kaza',
        'kaza namazi',
        'missed prayer',
        'makeup',
        'salah'
      ],
    ),
    IslamicIconEntry(
      id: 'ghusl',
      label: 'Ghusl (Full Ablution)',
      description: 'Ritual full-body purification (Ghusl / Gusül Abdesti).',
      category: IslamicIconCategory.prayerAndWorship,
      regularName: 'ghusl',
      solidName: 'solidGhusl',
      regular: FlutterIslamicIcons.ghusl,
      solid: FlutterIslamicIcons.solidGhusl,
      keywords: [
        'ghusl',
        'gusul',
        'boy abdesti',
        'purification',
        'bath',
        'taharat'
      ],
    ),
    IslamicIconEntry(
      id: 'funeral_prayer',
      label: 'Janazah Prayer',
      description:
          'Congregational funeral prayer (Salat al-Janazah / Cenaze Namazı).',
      category: IslamicIconCategory.prayerAndWorship,
      regularName: 'funeralPrayer',
      solidName: 'solidFuneralPrayer',
      regular: FlutterIslamicIcons.funeralPrayer,
      solid: FlutterIslamicIcons.solidFuneralPrayer,
      keywords: ['funeral', 'cenaze namazi', 'janazah', 'prayer', 'memorial'],
    ),
    IslamicIconEntry(
      id: 'duha',
      label: 'Duha (Forenoon)',
      description: 'Mid-morning Duha / Ishraq voluntary prayer time.',
      category: IslamicIconCategory.prayerTimes,
      regularName: 'duha',
      solidName: 'solidDuha',
      regular: FlutterIslamicIcons.duha,
      solid: FlutterIslamicIcons.solidDuha,
      keywords: [
        'duha',
        'kusluk',
        'forenoon',
        'morning',
        'sun',
        'prayer time',
        'vakit'
      ],
    ),
    IslamicIconEntry(
      id: 'midnight',
      label: 'Islamic Midnight',
      description: 'Midpoint of the night between Maghrib and Fajr.',
      category: IslamicIconCategory.prayerTimes,
      regularName: 'midnight',
      solidName: 'solidMidnight',
      regular: FlutterIslamicIcons.midnight,
      solid: FlutterIslamicIcons.solidMidnight,
      keywords: [
        'midnight',
        'gece yarisi',
        'night',
        'isha',
        'prayer time',
        'vakit'
      ],
    ),
    IslamicIconEntry(
      id: 'last_third_night',
      label: 'Last Third of Night',
      description:
          'Blessed pre-dawn final third of the night (Seher / Tahajjud time).',
      category: IslamicIconCategory.prayerTimes,
      regularName: 'lastThirdNight',
      solidName: 'solidLastThirdNight',
      regular: FlutterIslamicIcons.lastThirdNight,
      solid: FlutterIslamicIcons.solidLastThirdNight,
      keywords: [
        'last third',
        'seher',
        'tahajjud',
        'teheccud',
        'qiyam',
        'night',
        'vakit'
      ],
    ),
    IslamicIconEntry(
      id: 'surah',
      label: 'Surah (Chapter)',
      description:
          'Chapter heading divider representing a Surah of the Noble Quran.',
      category: IslamicIconCategory.quranAndKnowledge,
      regularName: 'surah',
      solidName: 'solidSurah',
      regular: FlutterIslamicIcons.surah,
      solid: FlutterIslamicIcons.solidSurah,
      keywords: ['surah', 'sure', 'chapter', 'quran', 'kuran', 'bolum'],
    ),
    IslamicIconEntry(
      id: 'juz',
      label: 'Juz (Section)',
      description: 'One of the 30 parts (Juz / Cüz) of the Noble Quran.',
      category: IslamicIconCategory.quranAndKnowledge,
      regularName: 'juz',
      solidName: 'solidJuz',
      regular: FlutterIslamicIcons.juz,
      solid: FlutterIslamicIcons.solidJuz,
      keywords: ['juz', 'cuz', 'part', 'section', 'quran', 'kuran', '30'],
    ),
    IslamicIconEntry(
      id: 'khatm',
      label: 'Khatm (Completion)',
      description: 'Completing a full recitation of the Noble Quran (Hatim).',
      category: IslamicIconCategory.quranAndKnowledge,
      regularName: 'khatm',
      solidName: 'solidKhatm',
      regular: FlutterIslamicIcons.khatm,
      solid: FlutterIslamicIcons.solidKhatm,
      keywords: ['khatm', 'hatim', 'completion', 'quran', 'kuran', 'reading'],
    ),
    IslamicIconEntry(
      id: 'hifz',
      label: 'Hifz (Memorization)',
      description:
          'Heart above open Quran symbolizing Quran memorization (Hafızlık).',
      category: IslamicIconCategory.quranAndKnowledge,
      regularName: 'hifz',
      solidName: 'solidHifz',
      regular: FlutterIslamicIcons.hifz,
      solid: FlutterIslamicIcons.solidHifz,
      keywords: [
        'hifz',
        'hifz',
        'hafiz',
        'ezber',
        'memorize',
        'quran',
        'kuran'
      ],
    ),
    IslamicIconEntry(
      id: 'tafsir',
      label: 'Tafsir (Exegesis)',
      description: 'Commentary and explanation of the Noble Quran (Tefsir).',
      category: IslamicIconCategory.quranAndKnowledge,
      regularName: 'tafsir',
      solidName: 'solidTafsir',
      regular: FlutterIslamicIcons.tafsir,
      solid: FlutterIslamicIcons.solidTafsir,
      keywords: [
        'tafsir',
        'tefsir',
        'commentary',
        'exegesis',
        'meaning',
        'quran'
      ],
    ),
    IslamicIconEntry(
      id: 'quran_search',
      label: 'Quran Search',
      description: 'Magnifying glass over Mushaf for searching Quranic verses.',
      category: IslamicIconCategory.quranAndKnowledge,
      regularName: 'quranSearch',
      solidName: 'solidQuranSearch',
      regular: FlutterIslamicIcons.quranSearch,
      solid: FlutterIslamicIcons.solidQuranSearch,
      keywords: ['search', 'arama', 'quran', 'kuran', 'ayah', 'find', 'lookup'],
    ),
    IslamicIconEntry(
      id: 'ayah_repeat',
      label: 'Repeat Ayah',
      description:
          'Looping arrows around Ayah star for verse memorization playback.',
      category: IslamicIconCategory.quranAndKnowledge,
      regularName: 'ayahRepeat',
      solidName: 'solidAyahRepeat',
      regular: FlutterIslamicIcons.ayahRepeat,
      solid: FlutterIslamicIcons.solidAyahRepeat,
      keywords: [
        'repeat',
        'tekrar',
        'loop',
        'ayah',
        'ayet',
        'memorize',
        'audio'
      ],
    ),
    IslamicIconEntry(
      id: 'ayah_translation',
      label: 'Ayah Translation (Meal)',
      description:
          'Globe paired with Ayah medallion for Quran translations and Meal.',
      category: IslamicIconCategory.quranAndKnowledge,
      regularName: 'ayahTranslation',
      solidName: 'solidAyahTranslation',
      regular: FlutterIslamicIcons.ayahTranslation,
      solid: FlutterIslamicIcons.solidAyahTranslation,
      keywords: ['translation', 'meal', 'tercume', 'language', 'ayah', 'quran'],
    ),
    IslamicIconEntry(
      id: 'qari',
      label: 'Qari (Reciter)',
      description: 'Quran reciter reading from the Mushaf.',
      category: IslamicIconCategory.quranAndKnowledge,
      regularName: 'qari',
      solidName: 'solidQari',
      regular: FlutterIslamicIcons.qari,
      solid: FlutterIslamicIcons.solidQari,
      keywords: ['qari', 'kari', 'reciter', 'imam', 'hafiz', 'audio', 'quran'],
    ),
    IslamicIconEntry(
      id: 'diacritics',
      label: 'Arabic Diacritics (Tashkeel)',
      description: 'Toggle showing Arabic vowel marks (Hareke / Teşkil).',
      category: IslamicIconCategory.quranAndKnowledge,
      regularName: 'diacritics',
      solidName: 'solidDiacritics',
      regular: FlutterIslamicIcons.diacritics,
      solid: FlutterIslamicIcons.solidDiacritics,
      keywords: [
        'diacritics',
        'hareke',
        'tashkeel',
        'teskil',
        'arabic',
        'quran',
        'text'
      ],
    ),
    IslamicIconEntry(
      id: 'diacritics_off',
      label: 'Hide Diacritics',
      description: 'Toggle hiding Arabic vowel marks (Hareke Gizle).',
      category: IslamicIconCategory.quranAndKnowledge,
      regularName: 'diacriticsOff',
      solidName: 'solidDiacriticsOff',
      regular: FlutterIslamicIcons.diacriticsOff,
      solid: FlutterIslamicIcons.solidDiacriticsOff,
      keywords: [
        'diacritics off',
        'hareke gizle',
        'tashkeel',
        'arabic',
        'plain text'
      ],
    ),
    IslamicIconEntry(
      id: 'arabic_font_size',
      label: 'Arabic Font Size',
      description:
          'Arabic calligraphy font-size control (Yazı Boyutu) for Quran readers.',
      category: IslamicIconCategory.quranAndKnowledge,
      regularName: 'arabicFontSize',
      solidName: 'solidArabicFontSize',
      regular: FlutterIslamicIcons.arabicFontSize,
      solid: FlutterIslamicIcons.solidArabicFontSize,
      keywords: [
        'font size',
        'yazi boyutu',
        'arabic',
        'hat',
        'text',
        'reader',
        'quran'
      ],
    ),
    IslamicIconEntry(
      id: 'islamic_library',
      label: 'Islamic Library',
      description: 'Arched bookshelf representing an Islamic digital library.',
      category: IslamicIconCategory.quranAndKnowledge,
      regularName: 'islamicLibrary',
      solidName: 'solidIslamicLibrary',
      regular: FlutterIslamicIcons.islamicLibrary,
      solid: FlutterIslamicIcons.solidIslamicLibrary,
      keywords: [
        'library',
        'kutuphane',
        'books',
        'kitaplar',
        'knowledge',
        'ilim'
      ],
    ),
    IslamicIconEntry(
      id: 'fiqh',
      label: 'Fiqh (Jurisprudence)',
      description:
          'Scales framed in an arch representing Islamic jurisprudence (Fıkıh).',
      category: IslamicIconCategory.quranAndKnowledge,
      regularName: 'fiqh',
      solidName: 'solidFiqh',
      regular: FlutterIslamicIcons.fiqh,
      solid: FlutterIslamicIcons.solidFiqh,
      keywords: ['fiqh', 'fikih', 'jurisprudence', 'law', 'shariah', 'ruling'],
    ),
    IslamicIconEntry(
      id: 'aqidah',
      label: 'Aqidah (Creed)',
      description:
          'Firmly knotted bond symbolizing Islamic creed and theology (Akaid).',
      category: IslamicIconCategory.quranAndKnowledge,
      regularName: 'aqidah',
      solidName: 'solidAqidah',
      regular: FlutterIslamicIcons.aqidah,
      solid: FlutterIslamicIcons.solidAqidah,
      keywords: ['aqidah', 'akaid', 'creed', 'belief', 'iman', 'theology'],
    ),
    IslamicIconEntry(
      id: 'seerah',
      label: 'Seerah (Prophetic Biography)',
      description:
          'Journey between Mecca and Madinah symbolizing the Prophetic Seerah.',
      category: IslamicIconCategory.quranAndKnowledge,
      regularName: 'seerah',
      solidName: 'solidSeerah',
      regular: FlutterIslamicIcons.seerah,
      solid: FlutterIslamicIcons.solidSeerah,
      keywords: [
        'seerah',
        'siyer',
        'hijrah',
        'hicret',
        'biography',
        'prophet',
        'history'
      ],
    ),
    IslamicIconEntry(
      id: 'fatwa',
      label: 'Fatwa (Q&A Ruling)',
      description: 'Scholarly Islamic legal answer and religious Q&A (Fetva).',
      category: IslamicIconCategory.quranAndKnowledge,
      regularName: 'fatwa',
      solidName: 'solidFatwa',
      regular: FlutterIslamicIcons.fatwa,
      solid: FlutterIslamicIcons.solidFatwa,
      keywords: [
        'fatwa',
        'fetva',
        'question',
        'soru',
        'answer',
        'ruling',
        'mufti'
      ],
    ),
    IslamicIconEntry(
      id: 'halaqah',
      label: 'Halaqah (Study Circle)',
      description:
          'Students gathered around a book in an Islamic study circle.',
      category: IslamicIconCategory.quranAndKnowledge,
      regularName: 'halaqah',
      solidName: 'solidHalaqah',
      regular: FlutterIslamicIcons.halaqah,
      solid: FlutterIslamicIcons.solidHalaqah,
      keywords: [
        'halaqah',
        'halka',
        'sohbet',
        'study circle',
        'class',
        'ders',
        'ilm'
      ],
    ),
    IslamicIconEntry(
      id: 'ruqyah',
      label: 'Ruqyah (Healing)',
      description:
          'Shield-shaped open Quran representing spiritual healing and protection.',
      category: IslamicIconCategory.quranAndKnowledge,
      regularName: 'ruqyah',
      solidName: 'solidRuqyah',
      regular: FlutterIslamicIcons.ruqyah,
      solid: FlutterIslamicIcons.solidRuqyah,
      keywords: [
        'ruqyah',
        'rukye',
        'sifa',
        'healing',
        'protection',
        'dua',
        'quran'
      ],
    ),
    IslamicIconEntry(
      id: 'wird',
      label: 'Daily Wird',
      description: 'Daily scheduled Quran or dhikr reading routine (Vird).',
      category: IslamicIconCategory.quranAndKnowledge,
      regularName: 'wird',
      solidName: 'solidWird',
      regular: FlutterIslamicIcons.wird,
      solid: FlutterIslamicIcons.solidWird,
      keywords: [
        'wird',
        'vird',
        'daily',
        'routine',
        'gunluk',
        'quran',
        'dhikr'
      ],
    ),
    IslamicIconEntry(
      id: 'adhkar_morning',
      label: 'Morning Adhkar',
      description:
          'Sun cradled by prayer beads for morning remembrances (Sabah Zikirleri).',
      category: IslamicIconCategory.dhikrAndTasbih,
      regularName: 'adhkarMorning',
      solidName: 'solidAdhkarMorning',
      regular: FlutterIslamicIcons.adhkarMorning,
      solid: FlutterIslamicIcons.solidAdhkarMorning,
      keywords: [
        'adhkar',
        'ezkar',
        'sabah',
        'morning',
        'dhikr',
        'zikir',
        'dua'
      ],
    ),
    IslamicIconEntry(
      id: 'adhkar_evening',
      label: 'Evening Adhkar',
      description:
          'Crescent cradled by prayer beads for evening remembrances (Akşam Zikirleri).',
      category: IslamicIconCategory.dhikrAndTasbih,
      regularName: 'adhkarEvening',
      solidName: 'solidAdhkarEvening',
      regular: FlutterIslamicIcons.adhkarEvening,
      solid: FlutterIslamicIcons.solidAdhkarEvening,
      keywords: [
        'adhkar',
        'ezkar',
        'aksam',
        'evening',
        'dhikr',
        'zikir',
        'dua'
      ],
    ),
    IslamicIconEntry(
      id: 'adhkar_sleep',
      label: 'Sleep Adhkar',
      description:
          'Bed cradled by prayer beads for bedtime supplications (Uyku Duası).',
      category: IslamicIconCategory.dhikrAndTasbih,
      regularName: 'adhkarSleep',
      solidName: 'solidAdhkarSleep',
      regular: FlutterIslamicIcons.adhkarSleep,
      solid: FlutterIslamicIcons.solidAdhkarSleep,
      keywords: ['adhkar', 'sleep', 'uyku', 'bedtime', 'gece', 'dua', 'dhikr'],
    ),
    IslamicIconEntry(
      id: 'adhkar_food',
      label: 'Meal Adhkar',
      description:
          'Meal bowl cradled by prayer beads for before/after eating Dua.',
      category: IslamicIconCategory.dhikrAndTasbih,
      regularName: 'adhkarFood',
      solidName: 'solidAdhkarFood',
      regular: FlutterIslamicIcons.adhkarFood,
      solid: FlutterIslamicIcons.solidAdhkarFood,
      keywords: ['adhkar', 'food', 'yemek duasi', 'meal', 'bismillah', 'dua'],
    ),
    IslamicIconEntry(
      id: 'salawat',
      label: 'Salawat',
      description: 'Sending peace and blessings upon Prophet Muhammad (PBUH).',
      category: IslamicIconCategory.dhikrAndTasbih,
      regularName: 'salawat',
      solidName: 'solidSalawat',
      regular: FlutterIslamicIcons.salawat,
      solid: FlutterIslamicIcons.solidSalawat,
      keywords: [
        'salawat',
        'salavat',
        'durood',
        'prophet',
        'muhammad',
        'dhikr',
        'zikir'
      ],
    ),
    IslamicIconEntry(
      id: 'suhoor_alarm',
      label: 'Suhoor Alarm',
      description: 'Pre-dawn alarm clock with crescent to wake up for Suhoor.',
      category: IslamicIconCategory.ramadanAndEid,
      regularName: 'suhoorAlarm',
      solidName: 'solidSuhoorAlarm',
      regular: FlutterIslamicIcons.suhoorAlarm,
      solid: FlutterIslamicIcons.solidSuhoorAlarm,
      keywords: [
        'suhoor',
        'sahur',
        'alarm',
        'wake',
        'ramadan',
        'ramazan',
        'clock'
      ],
    ),
    IslamicIconEntry(
      id: 'qada_fast',
      label: 'Qada Fast',
      description: 'Making up missed Ramadan fasting days (Kaza Orucu).',
      category: IslamicIconCategory.ramadanAndEid,
      regularName: 'qadaFast',
      solidName: 'solidQadaFast',
      regular: FlutterIslamicIcons.qadaFast,
      solid: FlutterIslamicIcons.solidQadaFast,
      keywords: [
        'qada fast',
        'kaza orucu',
        'fasting',
        'oruc',
        'sawm',
        'ramadan',
        'makeup'
      ],
    ),
    IslamicIconEntry(
      id: 'last_ten_nights',
      label: 'Last Ten Nights',
      description: 'Final blessed ten nights of Ramadan seeking Laylatul Qadr.',
      category: IslamicIconCategory.ramadanAndEid,
      regularName: 'lastTenNights',
      solidName: 'solidLastTenNights',
      regular: FlutterIslamicIcons.lastTenNights,
      solid: FlutterIslamicIcons.solidLastTenNights,
      keywords: [
        'last ten nights',
        'son on gece',
        'ramadan',
        'ramazan',
        'kadir',
        'itikaf'
      ],
    ),
    IslamicIconEntry(
      id: 'halal',
      label: 'Halal (Arabic)',
      description: 'Authentic Arabic \'حلال\' (Halal) mark inside a circle.',
      category: IslamicIconCategory.charityAndHalal,
      regularName: 'halal',
      solidName: 'solidHalal',
      regular: FlutterIslamicIcons.halal,
      solid: FlutterIslamicIcons.solidHalal,
      keywords: [
        'halal',
        'helal',
        'arabic',
        'permissible',
        'food',
        'certified'
      ],
    ),
    IslamicIconEntry(
      id: 'haram',
      label: 'Haram (Arabic)',
      description:
          'Authentic Arabic \'حرام\' (Haram) warning inside an octagon.',
      category: IslamicIconCategory.charityAndHalal,
      regularName: 'haram',
      solidName: 'solidHaram',
      regular: FlutterIslamicIcons.haram,
      solid: FlutterIslamicIcons.solidHaram,
      keywords: ['haram', 'forbidden', 'yasak', 'arabic', 'scanner', 'warning'],
    ),
    IslamicIconEntry(
      id: 'no_pork',
      label: 'Pork-Free',
      description:
          'Crossed-out pork symbol indicating pork-free / Halal ingredients.',
      category: IslamicIconCategory.charityAndHalal,
      regularName: 'noPork',
      solidName: 'solidNoPork',
      regular: FlutterIslamicIcons.noPork,
      solid: FlutterIslamicIcons.solidNoPork,
      keywords: [
        'no pork',
        'domuzsuz',
        'pork free',
        'halal',
        'haram',
        'scanner',
        'food'
      ],
    ),
    IslamicIconEntry(
      id: 'no_riba',
      label: 'Interest-Free (No Riba)',
      description:
          'Crossed-out percentage symbol representing Riba-free Islamic finance.',
      category: IslamicIconCategory.charityAndHalal,
      regularName: 'noRiba',
      solidName: 'solidNoRiba',
      regular: FlutterIslamicIcons.noRiba,
      solid: FlutterIslamicIcons.solidNoRiba,
      keywords: [
        'no riba',
        'faizsiz',
        'riba',
        'usury',
        'islamic finance',
        'halal finance'
      ],
    ),
    IslamicIconEntry(
      id: 'sadaqah_jariyah',
      label: 'Sadaqah Jariyah',
      description:
          'Open hand nurturing a growing palm representing ongoing charity.',
      category: IslamicIconCategory.charityAndHalal,
      regularName: 'sadaqahJariyah',
      solidName: 'solidSadaqahJariyah',
      regular: FlutterIslamicIcons.sadaqahJariyah,
      solid: FlutterIslamicIcons.solidSadaqahJariyah,
      keywords: [
        'sadaqah jariyah',
        'sadaka-i cariye',
        'ongoing charity',
        'tree',
        'waqf'
      ],
    ),
    IslamicIconEntry(
      id: 'water_well',
      label: 'Water Well Charity',
      description:
          'Water pump well symbolizing Sadaqah Jariyah clean water charity.',
      category: IslamicIconCategory.charityAndHalal,
      regularName: 'waterWell',
      solidName: 'solidWaterWell',
      regular: FlutterIslamicIcons.waterWell,
      solid: FlutterIslamicIcons.solidWaterWell,
      keywords: [
        'water well',
        'su kuyusu',
        'sadaqah jariyah',
        'charity',
        'water',
        'su'
      ],
    ),
    IslamicIconEntry(
      id: 'orphan_care',
      label: 'Orphan Sponsorship',
      description:
          'Protective hand over a child representing orphan care (Yetim Sponsorluğu).',
      category: IslamicIconCategory.charityAndHalal,
      regularName: 'orphanCare',
      solidName: 'solidOrphanCare',
      regular: FlutterIslamicIcons.orphanCare,
      solid: FlutterIslamicIcons.solidOrphanCare,
      keywords: [
        'orphan',
        'yetim',
        'sponsorship',
        'care',
        'charity',
        'kefalet'
      ],
    ),
    IslamicIconEntry(
      id: 'inheritance',
      label: 'Inheritance (Faraid)',
      description:
          'Divided estate shares representing Islamic inheritance law (Miras / Feraiz).',
      category: IslamicIconCategory.charityAndHalal,
      regularName: 'inheritance',
      solidName: 'solidInheritance',
      regular: FlutterIslamicIcons.inheritance,
      solid: FlutterIslamicIcons.solidInheritance,
      keywords: [
        'inheritance',
        'miras',
        'faraid',
        'feraiz',
        'estate',
        'fiqh',
        'calculator'
      ],
    ),
    IslamicIconEntry(
      id: 'umrah',
      label: 'Umrah',
      description:
          'Kaaba emblem symbolizing the minor pilgrimage (Umrah / Umre).',
      category: IslamicIconCategory.hajjAndUmrah,
      regularName: 'umrah',
      solidName: 'solidUmrah',
      regular: FlutterIslamicIcons.umrah,
      solid: FlutterIslamicIcons.solidUmrah,
      keywords: ['umrah', 'umre', 'kaaba', 'mecca', 'pilgrimage', 'hajj'],
    ),
    IslamicIconEntry(
      id: 'talbiyah',
      label: 'Talbiyah',
      description:
          'Pilgrim chanting Labbayk Allahumma Labbayk during Hajj and Umrah.',
      category: IslamicIconCategory.hajjAndUmrah,
      regularName: 'talbiyah',
      solidName: 'solidTalbiyah',
      regular: FlutterIslamicIcons.talbiyah,
      solid: FlutterIslamicIcons.solidTalbiyah,
      keywords: ['talbiyah', 'telbiye', 'labbayk', 'lebbeyk', 'hajj', 'umrah'],
    ),
    IslamicIconEntry(
      id: 'halq',
      label: 'Halq / Taqsir',
      description:
          'Ritual shaving or trimming of hair concluding Ihram in Hajj and Umrah.',
      category: IslamicIconCategory.hajjAndUmrah,
      regularName: 'halq',
      solidName: 'solidHalq',
      regular: FlutterIslamicIcons.halq,
      solid: FlutterIslamicIcons.solidHalq,
      keywords: ['halq', 'taqsir', 'tiras', 'ihram', 'hajj', 'umrah'],
    ),
    IslamicIconEntry(
      id: 'scholar',
      label: 'Islamic Scholar',
      description:
          'Portrait of a turbaned Islamic scholar / teacher (Alim / Hoca).',
      category: IslamicIconCategory.peopleAndCommunity,
      regularName: 'scholar',
      solidName: 'solidScholar',
      regular: FlutterIslamicIcons.scholar,
      solid: FlutterIslamicIcons.solidScholar,
      keywords: [
        'scholar',
        'alim',
        'hoca',
        'sheikh',
        'imam',
        'teacher',
        'mufti'
      ],
    ),
    IslamicIconEntry(
      id: 'niqab',
      label: 'Niqab',
      description: 'Muslim woman wearing traditional Niqab.',
      category: IslamicIconCategory.peopleAndCommunity,
      regularName: 'niqab',
      solidName: 'solidNiqab',
      regular: FlutterIslamicIcons.niqab,
      solid: FlutterIslamicIcons.solidNiqab,
      keywords: ['niqab', 'nikab', 'pece', 'hijab', 'woman', 'muslimah'],
    ),
    IslamicIconEntry(
      id: 'pillars_of_islam',
      label: 'Five Pillars of Islam',
      description:
          'Five architectural columns beneath a dome representing the 5 Pillars of Islam.',
      category: IslamicIconCategory.symbolsAndCalligraphy,
      regularName: 'pillarsOfIslam',
      solidName: 'solidPillarsOfIslam',
      regular: FlutterIslamicIcons.pillarsOfIslam,
      solid: FlutterIslamicIcons.solidPillarsOfIslam,
      keywords: [
        'pillars of islam',
        'islamin sartlari',
        'five pillars',
        '5',
        'foundation'
      ],
    ),
    IslamicIconEntry(
      id: 'pillars_of_iman',
      label: 'Six Pillars of Iman',
      description:
          'Six columns beneath a heart representing the 6 Articles of Faith.',
      category: IslamicIconCategory.symbolsAndCalligraphy,
      regularName: 'pillarsOfIman',
      solidName: 'solidPillarsOfIman',
      regular: FlutterIslamicIcons.pillarsOfIman,
      solid: FlutterIslamicIcons.solidPillarsOfIman,
      keywords: [
        'pillars of iman',
        'imanin sartlari',
        'six pillars',
        'faith',
        'aqidah'
      ],
    ),
  ];

  /// Map from every Dart getter name to its corresponding [IconData].
  static final Map<String, IconData> byName = Map.unmodifiable({
    for (final entry in entries) ...{
      entry.regularName: entry.regular,
      entry.solidName: entry.solid,
    },
  });

  /// Returns all entries belonging to [category].
  static List<IslamicIconEntry> byCategory(IslamicIconCategory category) =>
      entries.where((e) => e.category == category).toList(growable: false);

  /// Searches entries by name, label, category, description, or keywords.
  static List<IslamicIconEntry> search(
    String query, {
    IslamicIconCategory? category,
  }) {
    return entries
        .where(
          (e) =>
              (category == null || e.category == category) &&
              e.matchesQuery(query),
        )
        .toList(growable: false);
  }

  /// Finds the [IslamicIconEntry] containing [icon], or `null` if unknown.
  static IslamicIconEntry? entryOf(IconData icon) {
    for (final entry in entries) {
      if (entry.regular == icon || entry.solid == icon) {
        return entry;
      }
    }
    return null;
  }

  /// Returns the regular outline counterpart of [icon], or [icon] itself
  /// if it is already regular or not found in the catalog.
  static IconData toRegular(IconData icon) => entryOf(icon)?.regular ?? icon;

  /// Returns the solid filled counterpart of [icon], or [icon] itself
  /// if it is already solid or not found in the catalog.
  static IconData toSolid(IconData icon) => entryOf(icon)?.solid ?? icon;
}

/// Convenience extensions on [IconData] for switching between Regular and
/// Solid variants and inspecting catalog metadata.
extension IslamicIconDataExtension on IconData {
  /// Catalog entry for this icon, or `null` if it is not from
  /// [FlutterIslamicIcons].
  IslamicIconEntry? get catalogEntry => IslamicIconsCatalog.entryOf(this);

  /// Whether this icon is the solid filled variant in [IslamicIconsCatalog].
  bool get isSolid => catalogEntry?.solid == this;

  /// Returns the regular outline counterpart of this icon.
  IconData get asRegular => IslamicIconsCatalog.toRegular(this);

  /// Returns the solid filled counterpart of this icon.
  IconData get asSolid => IslamicIconsCatalog.toSolid(this);

  /// Returns this icon in the requested [style].
  IconData withStyle(IslamicIconStyle style) =>
      catalogEntry?.byStyle(style) ?? this;
}
