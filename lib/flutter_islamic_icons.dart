library;

import 'package:flutter/widgets.dart';

/// [FlutterIslamicIcons] IS a Main Class
class FlutterIslamicIcons {
  FlutterIslamicIcons._();

  IconData getIconByName(String name) {
    if (mappedIcon[name] == null) {
      throw Exception('Icon with name $name not found');
    }
    return mappedIcon[name]!;
  }

  static const mappedIcon = {
    'solidKaaba': FlutterIslamicIcons.solidKaaba,
    'solidAllah': FlutterIslamicIcons.solidAllah,
    'solidMohammad': FlutterIslamicIcons.solidMohammad,
    'solidMosque': FlutterIslamicIcons.solidMosque,
    'solidPrayer': FlutterIslamicIcons.solidPrayer,
    'solidSajadah': FlutterIslamicIcons.solidSajadah,
    'solidDrum': FlutterIslamicIcons.solidDrum,
    'solidCrescentMoon': FlutterIslamicIcons.solidCrescentMoon,
    'solidTasbih2': FlutterIslamicIcons.solidTasbih2,
    'solidPrayingPerson': FlutterIslamicIcons.solidPrayingPerson,
    'solidCommunity': FlutterIslamicIcons.solidCommunity,
    'islam': FlutterIslamicIcons.islam,
    'solidLantern': FlutterIslamicIcons.solidLantern,
    'solidKowtow': FlutterIslamicIcons.solidKowtow,
    'solidQuran': FlutterIslamicIcons.solidQuran,
    'solidCow': FlutterIslamicIcons.solidCow,
    'solidAllah99': FlutterIslamicIcons.solidAllah99,
    'solidDrum2': FlutterIslamicIcons.solidDrum2,
    'sheep': FlutterIslamicIcons.sheep,
    'solidFamily': FlutterIslamicIcons.solidFamily,
    'solidIftar': FlutterIslamicIcons.solidIftar,
    'solidHadji': FlutterIslamicIcons.solidHadji,
    'solidLocationMuslim': FlutterIslamicIcons.solidLocationMuslim,
    'solidMinaret': FlutterIslamicIcons.solidMinaret,
    'mosque': FlutterIslamicIcons.mosque,
    'solidMuslimah': FlutterIslamicIcons.solidMuslimah,
    'solidMuslimah2': FlutterIslamicIcons.solidMuslimah2,
    'solidMuslim': FlutterIslamicIcons.solidMuslim,
    'solidMuslim2': FlutterIslamicIcons.solidMuslim2,
    'solidQibla': FlutterIslamicIcons.solidQibla,
    'solidQibla2': FlutterIslamicIcons.solidQibla2,
    'solidQuran2': FlutterIslamicIcons.solidQuran2,
    'solidSheep': FlutterIslamicIcons.solidSheep,
    'solidTakbir': FlutterIslamicIcons.solidTakbir,
    'solidTasbih': FlutterIslamicIcons.solidTasbih,
    'solidTasbih3': FlutterIslamicIcons.solidTasbih3,
    'solidTasbihHand': FlutterIslamicIcons.solidTasbihHand,
    'solidTawhid': FlutterIslamicIcons.solidTawhid,
    'solidWudhu': FlutterIslamicIcons.solidWudhu,
    'solidZakat': FlutterIslamicIcons.solidZakat,
    'tasbih2': FlutterIslamicIcons.tasbih2,
    'tawhid': FlutterIslamicIcons.tawhid,
    'zakat': FlutterIslamicIcons.zakat,
    'tasbihHand': FlutterIslamicIcons.tasbihHand,
    'tasbih': FlutterIslamicIcons.tasbih,
    'wudhu': FlutterIslamicIcons.wudhu,
    'takbir': FlutterIslamicIcons.takbir,
    'tasbih3': FlutterIslamicIcons.tasbih3,
    'allah99': FlutterIslamicIcons.allah99,
    'allahText': FlutterIslamicIcons.allahText,
    'community': FlutterIslamicIcons.community,
    'allah': FlutterIslamicIcons.allah,
    'cow': FlutterIslamicIcons.cow,
    'crescentMoon': FlutterIslamicIcons.crescentMoon,
    'calendar': FlutterIslamicIcons.calendar,
    'drum2': FlutterIslamicIcons.drum2,
    'family': FlutterIslamicIcons.family,
    'iftar': FlutterIslamicIcons.iftar,
    'drum': FlutterIslamicIcons.drum,
    'hadji': FlutterIslamicIcons.hadji,
    'locationMuslim': FlutterIslamicIcons.locationMuslim,
    'locationMosque': FlutterIslamicIcons.locationMosque,
    'lantern': FlutterIslamicIcons.lantern,
    'kaaba': FlutterIslamicIcons.kaaba,
    'muslim': FlutterIslamicIcons.muslim,
    'muslim2': FlutterIslamicIcons.muslim2,
    'muslimah': FlutterIslamicIcons.muslimah,
    'kowtow': FlutterIslamicIcons.kowtow,
    'mohammad': FlutterIslamicIcons.mohammad,
    'muslimah2': FlutterIslamicIcons.muslimah2,
    'prayer': FlutterIslamicIcons.prayer,
    'prayingPerson': FlutterIslamicIcons.prayingPerson,
    'qibla': FlutterIslamicIcons.qibla,
    'qibla2': FlutterIslamicIcons.qibla2,
    'quran2': FlutterIslamicIcons.quran2,
    'ramadan': FlutterIslamicIcons.ramadan,
    'sajadah': FlutterIslamicIcons.sajadah,
    'quran': FlutterIslamicIcons.quran
  };

  /// Font name
  static const _kFontFam = 'IslamicIcons';

  /// Package name
  static const String _kFontPkg = 'flutter_islamic_icons';

  /// Allah 99 Icon
  static const IconData allah99 =
      IconData(0xe800, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Allah Text Icon
  static const IconData allahText =
      IconData(0xe801, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Community Icon
  static const IconData community =
      IconData(0xe802, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Allah Icon
  static const IconData allah =
      IconData(0xe803, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Cow Icon
  static const IconData cow =
      IconData(0xe804, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Crescent Moon Icon
  static const IconData crescentMoon =
      IconData(0xe805, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Calendar Icon
  static const IconData calendar =
      IconData(0xe806, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Drum 2 Icon
  static const IconData drum2 =
      IconData(0xe807, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Family Icon
  static const IconData family =
      IconData(0xe808, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Iftar Icon
  static const IconData iftar =
      IconData(0xe809, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Islam Icon
  static const IconData islam =
      IconData(0xe80a, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Drum Icon
  static const IconData drum =
      IconData(0xe80b, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Hadji Icon
  static const IconData hadji =
      IconData(0xe80c, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Location Muslim Icon
  static const IconData locationMuslim =
      IconData(0xe80d, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Location Mosque Icon
  static const IconData locationMosque =
      IconData(0xe80e, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Lantern Icon
  static const IconData lantern =
      IconData(0xe80f, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Kaaba Icon
  static const IconData kaaba =
      IconData(0xe810, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Muslim Icon
  static const IconData muslim =
      IconData(0xe811, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Muslim2 Icon
  static const IconData muslim2 =
      IconData(0xe812, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Muslimah Icon
  static const IconData muslimah =
      IconData(0xe813, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Kowtow Icon
  static const IconData kowtow =
      IconData(0xe814, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Mohammad Icon
  static const IconData mohammad =
      IconData(0xe815, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Muslimah 2 Icon
  static const IconData muslimah2 =
      IconData(0xe816, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Prayer Icon
  static const IconData prayer =
      IconData(0xe817, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// PrayingPerson Icon
  static const IconData prayingPerson =
      IconData(0xe818, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Qibla Icon
  static const IconData qibla =
      IconData(0xe819, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Qibla 2 Icon
  static const IconData qibla2 =
      IconData(0xe81a, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Quran 2 Icon
  static const IconData quran2 =
      IconData(0xe81b, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Ramadan Icon
  static const IconData ramadan =
      IconData(0xe81c, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Sajadah Icon
  static const IconData sajadah =
      IconData(0xe81d, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Quran Icon
  static const IconData quran =
      IconData(0xe81e, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Solid Allah Icon
  static const IconData solidAllah =
      IconData(0xe81f, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Solid Community Icon
  static const IconData solidCommunity =
      IconData(0xe820, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Solid Drum 2 Icon
  static const IconData solidDrum2 =
      IconData(0xe821, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Solid Drum Icon
  static const IconData solidDrum =
      IconData(0xe822, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Solid Crescent Moon Icon
  static const IconData solidCrescentMoon =
      IconData(0xe823, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Sheep Icon
  static const IconData sheep =
      IconData(0xe824, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Solid Allah 99 Icon
  static const IconData solidAllah99 =
      IconData(0xe825, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Solid Cow Icon
  static const IconData solidCow =
      IconData(0xe826, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Solid Family Icon
  static const IconData solidFamily =
      IconData(0xe827, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Solid Iftar Icon
  static const IconData solidIftar =
      IconData(0xe828, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Solid Kaaba Icon
  static const IconData solidKaaba =
      IconData(0xe829, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Solid Lantern Icon
  static const IconData solidLantern =
      IconData(0xe82a, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Solid Kowtow Icon
  static const IconData solidKowtow =
      IconData(0xe82b, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Solid Hadji Icon
  static const IconData solidHadji =
      IconData(0xe82c, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Solid Location Muslim Icon
  static const IconData solidLocationMuslim =
      IconData(0xe82d, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Solid Minaret Icon
  static const IconData solidMinaret =
      IconData(0xe82e, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Solid Mohammad Icon
  static const IconData solidMohammad =
      IconData(0xe82f, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Solid Mosque Icon
  static const IconData solidMosque =
      IconData(0xe830, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Solid Muslimah Icon
  static const IconData solidMuslimah =
      IconData(0xe831, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Solid Muslimah 2 Icon
  static const IconData solidMuslimah2 =
      IconData(0xe832, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Solid Muslim Icon
  static const IconData solidMuslim =
      IconData(0xe833, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Solid Muslim 2 Icon
  static const IconData solidMuslim2 =
      IconData(0xe834, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Solid Prayer Icon
  static const IconData solidPrayer =
      IconData(0xe835, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Solid Praying Person Icon
  static const IconData solidPrayingPerson =
      IconData(0xe836, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Solid Qibla Icon
  static const IconData solidQibla =
      IconData(0xe837, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Solid Qibla 2 Icon
  static const IconData solidQibla2 =
      IconData(0xe838, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Mosque Icon
  static const IconData mosque =
      IconData(0xe839, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Solid Quran Icon
  static const IconData solidQuran =
      IconData(0xe83a, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Solid Quran 2 Icon
  static const IconData solidQuran2 =
      IconData(0xe83b, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Solid Sajadah Icon
  static const IconData solidSajadah =
      IconData(0xe83c, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Solid Sheep Icon
  static const IconData solidSheep =
      IconData(0xe83d, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Solid Takbir Icon
  static const IconData solidTakbir =
      IconData(0xe83e, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Solid Tasbih Icon
  static const IconData solidTasbih =
      IconData(0xe83f, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Solid Tasbih 2 Icon
  static const IconData solidTasbih2 =
      IconData(0xe84f, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Solid Tasbih 3 Icon
  static const IconData solidTasbih3 =
      IconData(0xe841, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Solid Tasbih Hand Icon
  static const IconData solidTasbihHand =
      IconData(0xe842, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Solid Tawhid Icon
  static const IconData solidTawhid =
      IconData(0xe843, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Solid Wudhu Icon
  static const IconData solidWudhu =
      IconData(0xe844, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Solid Zakat Icon
  static const IconData solidZakat =
      IconData(0xe845, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Tasbih 2 Icon
  static const IconData tasbih2 =
      IconData(0xe84e, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Tawhid Icon
  static const IconData tawhid =
      IconData(0xe847, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Zakat Icon
  static const IconData zakat =
      IconData(0xe848, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Tasbih Hand Icon
  static const IconData tasbihHand =
      IconData(0xe849, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Tasbih Icon
  static const IconData tasbih =
      IconData(0xe84a, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Wudhu Icon
  static const IconData wudhu =
      IconData(0xe84b, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Takbir Icon
  static const IconData takbir =
      IconData(0xe84c, fontFamily: _kFontFam, fontPackage: _kFontPkg);

  /// Tasbih 3 Icon
  static const IconData tasbih3 =
      IconData(0xe84d, fontFamily: _kFontFam, fontPackage: _kFontPkg);
}
