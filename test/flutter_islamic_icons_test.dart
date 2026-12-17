import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/widgets.dart';
import 'package:flutter_islamic_icons/catalog.dart';
import 'package:flutter_test/flutter_test.dart';

/// Minimal TrueType binary reader used to validate `assets/fonts/IslamicIcons.ttf`
/// directly in unit tests without any third-party dependencies.
class _TrueTypeInspector {
  _TrueTypeInspector(Uint8List bytes) : _data = ByteData.sublistView(bytes) {
    final numTables = _data.getUint16(4);
    for (var i = 0; i < numTables; i++) {
      final offset = 12 + i * 16;
      final tag = String.fromCharCodes([
        _data.getUint8(offset),
        _data.getUint8(offset + 1),
        _data.getUint8(offset + 2),
        _data.getUint8(offset + 3),
      ]);
      final tableOffset = _data.getUint32(offset + 8);
      final tableLength = _data.getUint32(offset + 12);
      tables[tag] = (tableOffset, tableLength);
    }
  }

  final ByteData _data;
  final Map<String, (int offset, int length)> tables = {};

  int get unitsPerEm => _data.getUint16(tables['head']!.$1 + 18);
  int get indexToLocFormat => _data.getInt16(tables['head']!.$1 + 50);
  int get ascent => _data.getInt16(tables['hhea']!.$1 + 4);
  int get descent => _data.getInt16(tables['hhea']!.$1 + 6);
  int get lineGap => _data.getInt16(tables['hhea']!.$1 + 8);
  int get numberOfHMetrics => _data.getUint16(tables['hhea']!.$1 + 34);
  int get numGlyphs => _data.getUint16(tables['maxp']!.$1 + 4);

  /// Parses BMP Format 4 `cmap` subtable into `{codePoint: glyphId}`.
  Map<int, int> parseCmapFormat4() {
    final cmapOffset = tables['cmap']!.$1;
    final numSubtables = _data.getUint16(cmapOffset + 2);
    int? format4Offset;

    for (var i = 0; i < numSubtables; i++) {
      final recOffset = cmapOffset + 4 + i * 8;
      final subtableOffset = cmapOffset + _data.getUint32(recOffset + 4);
      final format = _data.getUint16(subtableOffset);
      if (format == 4) {
        format4Offset = subtableOffset;
        break;
      }
    }
    if (format4Offset == null) {
      throw StateError('No Format 4 cmap subtable found in TTF.');
    }

    final segCount = _data.getUint16(format4Offset + 6) ~/ 2;
    final endCodeBase = format4Offset + 14;
    final startCodeBase = endCodeBase + segCount * 2 + 2;
    final idDeltaBase = startCodeBase + segCount * 2;
    final idRangeOffsetBase = idDeltaBase + segCount * 2;

    final map = <int, int>{};
    for (var i = 0; i < segCount; i++) {
      final endCode = _data.getUint16(endCodeBase + i * 2);
      final startCode = _data.getUint16(startCodeBase + i * 2);
      final idDelta = _data.getInt16(idDeltaBase + i * 2);
      final idRangeOffsetPos = idRangeOffsetBase + i * 2;
      final idRangeOffset = _data.getUint16(idRangeOffsetPos);

      if (startCode == 0xFFFF && endCode == 0xFFFF) continue;

      for (var cp = startCode; cp <= endCode; cp++) {
        int glyphId;
        if (idRangeOffset == 0) {
          glyphId = (cp + idDelta) & 0xFFFF;
        } else {
          final glyphIndexAddr =
              idRangeOffsetPos + idRangeOffset + (cp - startCode) * 2;
          glyphId = _data.getUint16(glyphIndexAddr);
          if (glyphId != 0) {
            glyphId = (glyphId + idDelta) & 0xFFFF;
          }
        }
        if (glyphId != 0) {
          map[cp] = glyphId;
        }
      }
    }
    return map;
  }

  /// Returns the advanceWidth of [glyphId] from `hmtx`.
  int advanceWidthOf(int glyphId) {
    final hmtxOffset = tables['hmtx']!.$1;
    final metricIndex =
        glyphId < numberOfHMetrics ? glyphId : numberOfHMetrics - 1;
    return _data.getUint16(hmtxOffset + metricIndex * 4);
  }

  /// Returns `numberOfContours` for [glyphId] from `loca` + `glyf` (0 if empty).
  int contourCountOf(int glyphId) {
    final locaOffset = tables['loca']!.$1;
    final glyfOffset = tables['glyf']!.$1;
    final int start;
    final int end;
    if (indexToLocFormat == 0) {
      start = _data.getUint16(locaOffset + glyphId * 2) * 2;
      end = _data.getUint16(locaOffset + (glyphId + 1) * 2) * 2;
    } else {
      start = _data.getUint32(locaOffset + glyphId * 4);
      end = _data.getUint32(locaOffset + (glyphId + 1) * 4);
    }
    if (end <= start) return 0;
    return _data.getInt16(glyfOffset + start);
  }
}

void main() {
  group('FlutterIslamicIcons v1.0.2 backwards compatibility', () {
    test('all 78 legacy v1.0.2 getters exist with exact legacy codepoints', () {
      const legacyIcons = <String, (IconData, int)>{
        'allah99': (FlutterIslamicIcons.allah99, 0xe800),
        'allahText': (FlutterIslamicIcons.allahText, 0xe801),
        'community': (FlutterIslamicIcons.community, 0xe802),
        'allah': (FlutterIslamicIcons.allah, 0xe803),
        'cow': (FlutterIslamicIcons.cow, 0xe804),
        'crescentMoon': (FlutterIslamicIcons.crescentMoon, 0xe805),
        'calendar': (FlutterIslamicIcons.calendar, 0xe806),
        'drum2': (FlutterIslamicIcons.drum2, 0xe807),
        'family': (FlutterIslamicIcons.family, 0xe808),
        'iftar': (FlutterIslamicIcons.iftar, 0xe809),
        'islam': (FlutterIslamicIcons.islam, 0xe80a),
        'drum': (FlutterIslamicIcons.drum, 0xe80b),
        'hadji': (FlutterIslamicIcons.hadji, 0xe80c),
        'locationMuslim': (FlutterIslamicIcons.locationMuslim, 0xe80d),
        'locationMosque': (FlutterIslamicIcons.locationMosque, 0xe80e),
        'lantern': (FlutterIslamicIcons.lantern, 0xe80f),
        'kaaba': (FlutterIslamicIcons.kaaba, 0xe810),
        'muslim': (FlutterIslamicIcons.muslim, 0xe811),
        'muslim2': (FlutterIslamicIcons.muslim2, 0xe812),
        'muslimah': (FlutterIslamicIcons.muslimah, 0xe813),
        'kowtow': (FlutterIslamicIcons.kowtow, 0xe814),
        'mohammad': (FlutterIslamicIcons.mohammad, 0xe815),
        'muslimah2': (FlutterIslamicIcons.muslimah2, 0xe816),
        'prayer': (FlutterIslamicIcons.prayer, 0xe817),
        'prayingPerson': (FlutterIslamicIcons.prayingPerson, 0xe818),
        'qibla': (FlutterIslamicIcons.qibla, 0xe819),
        'qibla2': (FlutterIslamicIcons.qibla2, 0xe81a),
        'quran2': (FlutterIslamicIcons.quran2, 0xe81b),
        'ramadan': (FlutterIslamicIcons.ramadan, 0xe81c),
        'sajadah': (FlutterIslamicIcons.sajadah, 0xe81d),
        'quran': (FlutterIslamicIcons.quran, 0xe81e),
        'solidAllah': (FlutterIslamicIcons.solidAllah, 0xe81f),
        'solidCommunity': (FlutterIslamicIcons.solidCommunity, 0xe820),
        'solidDrum2': (FlutterIslamicIcons.solidDrum2, 0xe821),
        'solidDrum': (FlutterIslamicIcons.solidDrum, 0xe822),
        'solidCrescentMoon': (FlutterIslamicIcons.solidCrescentMoon, 0xe823),
        'sheep': (FlutterIslamicIcons.sheep, 0xe824),
        'solidAllah99': (FlutterIslamicIcons.solidAllah99, 0xe825),
        'solidCow': (FlutterIslamicIcons.solidCow, 0xe826),
        'solidFamily': (FlutterIslamicIcons.solidFamily, 0xe827),
        'solidIftar': (FlutterIslamicIcons.solidIftar, 0xe828),
        'solidKaaba': (FlutterIslamicIcons.solidKaaba, 0xe829),
        'solidLantern': (FlutterIslamicIcons.solidLantern, 0xe82a),
        'solidKowtow': (FlutterIslamicIcons.solidKowtow, 0xe82b),
        'solidHadji': (FlutterIslamicIcons.solidHadji, 0xe82c),
        'solidLocationMuslim': (
          FlutterIslamicIcons.solidLocationMuslim,
          0xe82d
        ),
        'solidMinaret': (FlutterIslamicIcons.solidMinaret, 0xe82e),
        'solidMohammad': (FlutterIslamicIcons.solidMohammad, 0xe82f),
        'solidMosque': (FlutterIslamicIcons.solidMosque, 0xe830),
        'solidMuslimah': (FlutterIslamicIcons.solidMuslimah, 0xe831),
        'solidMuslimah2': (FlutterIslamicIcons.solidMuslimah2, 0xe832),
        'solidMuslim': (FlutterIslamicIcons.solidMuslim, 0xe833),
        'solidMuslim2': (FlutterIslamicIcons.solidMuslim2, 0xe834),
        'solidPrayer': (FlutterIslamicIcons.solidPrayer, 0xe835),
        'solidPrayingPerson': (FlutterIslamicIcons.solidPrayingPerson, 0xe836),
        'solidQibla': (FlutterIslamicIcons.solidQibla, 0xe837),
        'solidQibla2': (FlutterIslamicIcons.solidQibla2, 0xe838),
        'mosque': (FlutterIslamicIcons.mosque, 0xe839),
        'solidQuran': (FlutterIslamicIcons.solidQuran, 0xe83a),
        'solidQuran2': (FlutterIslamicIcons.solidQuran2, 0xe83b),
        'solidSajadah': (FlutterIslamicIcons.solidSajadah, 0xe83c),
        'solidSheep': (FlutterIslamicIcons.solidSheep, 0xe83d),
        'solidTakbir': (FlutterIslamicIcons.solidTakbir, 0xe83e),
        'solidTasbih': (FlutterIslamicIcons.solidTasbih, 0xe83f),
        'solidTasbih3': (FlutterIslamicIcons.solidTasbih3, 0xe841),
        'solidTasbihHand': (FlutterIslamicIcons.solidTasbihHand, 0xe842),
        'solidTawhid': (FlutterIslamicIcons.solidTawhid, 0xe843),
        'solidWudhu': (FlutterIslamicIcons.solidWudhu, 0xe844),
        'solidZakat': (FlutterIslamicIcons.solidZakat, 0xe845),
        'tawhid': (FlutterIslamicIcons.tawhid, 0xe847),
        'zakat': (FlutterIslamicIcons.zakat, 0xe848),
        'tasbihHand': (FlutterIslamicIcons.tasbihHand, 0xe849),
        'tasbih': (FlutterIslamicIcons.tasbih, 0xe84a),
        'wudhu': (FlutterIslamicIcons.wudhu, 0xe84b),
        'takbir': (FlutterIslamicIcons.takbir, 0xe84c),
        'tasbih3': (FlutterIslamicIcons.tasbih3, 0xe84d),
        'tasbih2': (FlutterIslamicIcons.tasbih2, 0xe84e),
        'solidTasbih2': (FlutterIslamicIcons.solidTasbih2, 0xe84f),
      };

      expect(legacyIcons.length, 78);
      for (final MapEntry(:key, value: (icon, expectedCodePoint))
          in legacyIcons.entries) {
        expect(icon.codePoint, expectedCodePoint, reason: key);
        expect(icon.fontFamily, FlutterIslamicIcons.fontFamily, reason: key);
        expect(icon.fontPackage, FlutterIslamicIcons.fontPackage, reason: key);
      }
    });
  });

  group('IslamicIcons.ttf binary & SVG parity', () {
    late _TrueTypeInspector ttf;
    late Map<int, int> cmap;

    setUpAll(() {
      final fontFile = File('assets/fonts/IslamicIcons.ttf');
      expect(fontFile.existsSync(), isTrue);
      ttf = _TrueTypeInspector(fontFile.readAsBytesSync());
      cmap = ttf.parseCmapFormat4();
    });

    test('TTF has clean 1024-UPM metrics and required TrueType tables', () {
      for (final tag in [
        'head',
        'hhea',
        'maxp',
        'OS/2',
        'hmtx',
        'cmap',
        'loca',
        'glyf',
        'name',
        'post',
      ]) {
        expect(ttf.tables.containsKey(tag), isTrue, reason: 'Missing $tag');
      }
      expect(ttf.unitsPerEm, 1024);
      expect(ttf.ascent, 1024);
      expect(ttf.descent, 0);
      expect(ttf.lineGap, 0);
      expect(ttf.numGlyphs, FlutterIslamicIcons.iconCount + 1); // + .notdef
    });

    test('every Dart icon maps 1:1 to a valid non-empty 1024-width glyph', () {
      final allIcons = IslamicIconsCatalog.byName;
      expect(allIcons.length, FlutterIslamicIcons.iconCount);
      expect(cmap.length, FlutterIslamicIcons.iconCount);

      final seenCodePoints = <int>{};
      for (final MapEntry(key: name, value: icon) in allIcons.entries) {
        expect(
          seenCodePoints.add(icon.codePoint),
          isTrue,
          reason: 'Duplicate codePoint for $name',
        );
        expect(icon.fontFamily, 'IslamicIcons');
        expect(icon.fontPackage, 'flutter_islamic_icons');

        final glyphId = cmap[icon.codePoint];
        expect(glyphId, isNotNull, reason: 'Missing cmap glyph for $name');
        expect(
          ttf.advanceWidthOf(glyphId!),
          1024,
          reason: 'Non-uniform advanceWidth for $name',
        );
        expect(
          ttf.contourCountOf(glyphId),
          greaterThanOrEqualTo(1),
          reason: 'Empty glyph contours for $name',
        );
      }
    });

    test('every catalog entry has matching regular and solid 24x24 SVGs', () {
      for (final entry in IslamicIconsCatalog.entries) {
        for (final styleDir in ['regular', 'solid']) {
          final svgFile = File('assets/svg/$styleDir/${entry.id}.svg');
          expect(
            svgFile.existsSync(),
            isTrue,
            reason: 'Missing SVG: ${svgFile.path}',
          );
          final content = svgFile.readAsStringSync();
          expect(content, contains('viewBox="0 0 24 24"'));
          expect(content, contains('fill="currentColor"'));
          expect(content, contains('<path d="'));
        }
      }
    });
  });

  group('IslamicIconsCatalog API', () {
    test('all categories contain icons and counts match 376 total', () {
      expect(FlutterIslamicIcons.iconCount, 376);
      expect(IslamicIconsCatalog.entries.length, 188);
      expect(IslamicIconsCatalog.byName.length, 376);

      var sum = 0;
      for (final category in IslamicIconCategory.values) {
        final items = IslamicIconsCatalog.byCategory(category);
        expect(items, isNotEmpty, reason: 'Empty category $category');
        sum += items.length;
      }
      expect(sum, IslamicIconsCatalog.entries.length);
    });

    test('multilingual search works for English, Arabic, and Turkish', () {
      expect(
        IslamicIconsCatalog.search('kabe').any((e) => e.id == 'kaaba'),
        isTrue,
      );
      expect(
        IslamicIconsCatalog.search('zikirmatik')
            .any((e) => e.id == 'zikirmatik'),
        isTrue,
      );
      expect(
        IslamicIconsCatalog.search('helal').any((e) => e.id == 'halal'),
        isTrue,
      );
      expect(
        IslamicIconsCatalog.search('ramazan').length,
        greaterThanOrEqualTo(10),
      );
      expect(
        IslamicIconsCatalog.search(
          'quran',
          category: IslamicIconCategory.quranAndKnowledge,
        ),
        isNotEmpty,
      );
    });

    test('toRegular, toSolid, and extensions round-trip cleanly for every icon',
        () {
      for (final entry in IslamicIconsCatalog.entries) {
        expect(IslamicIconsCatalog.toSolid(entry.regular), entry.solid);
        expect(IslamicIconsCatalog.toSolid(entry.solid), entry.solid);
        expect(IslamicIconsCatalog.toRegular(entry.solid), entry.regular);
        expect(IslamicIconsCatalog.toRegular(entry.regular), entry.regular);
        expect(entry.byStyle(IslamicIconStyle.regular), entry.regular);
        expect(entry.byStyle(IslamicIconStyle.solid), entry.solid);
        expect(entry.regular.asSolid, entry.solid);
        expect(entry.solid.asRegular, entry.regular);
        expect(entry.regular.isSolid, isFalse);
        expect(entry.solid.isSolid, isTrue);
        expect(entry.regular.withStyle(IslamicIconStyle.solid), entry.solid);
        expect(entry.solid.catalogEntry, entry);
      }
    });
  });

  group('Widget rendering', () {
    testWidgets('renders Icon and IslamicIcon widgets cleanly', (tester) async {
      await tester.pumpWidget(
        const Directionality(
          textDirection: TextDirection.ltr,
          child: Wrap(
            children: [
              Icon(FlutterIslamicIcons.kaaba, size: 24),
              Icon(FlutterIslamicIcons.solidKaaba, size: 32),
              IslamicIcon(FlutterIslamicIcons.masjidNabawi, size: 28),
              IslamicIcon(FlutterIslamicIcons.solidHalal, size: 28),
              IslamicIcon.toggle(
                regular: FlutterIslamicIcons.mosque,
                solid: FlutterIslamicIcons.solidMosque,
                isSolid: false,
                size: 24,
              ),
              IslamicIcon.toggle(
                regular: FlutterIslamicIcons.quranRehal,
                solid: FlutterIslamicIcons.solidQuranRehal,
                isSolid: true,
                size: 32,
              ),
            ],
          ),
        ),
      );

      expect(find.byIcon(FlutterIslamicIcons.kaaba), findsOneWidget);
      expect(find.byIcon(FlutterIslamicIcons.solidHalal), findsOneWidget);
      expect(find.byIcon(FlutterIslamicIcons.mosque), findsOneWidget);
      expect(find.byIcon(FlutterIslamicIcons.solidQuranRehal), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });
}
