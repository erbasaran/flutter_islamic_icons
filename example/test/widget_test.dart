import 'package:example/main.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_islamic_icons/catalog.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('displays Islamic icons gallery, search, inspector, and showcase',
      (tester) async {
    await tester.pumpWidget(const IslamicIconsExampleApp());
    await tester.pumpAndSettle();

    expect(find.text('Flutter Islamic Icons'), findsOneWidget);
    expect(find.byIcon(FlutterIslamicIcons.kaaba), findsOneWidget);

    // Search using Arabic/English/Turkish keyword
    await tester.enterText(find.byType(SearchBar), 'halal');
    await tester.pumpAndSettle();

    expect(find.byIcon(FlutterIslamicIcons.halal), findsOneWidget);
    expect(find.byIcon(FlutterIslamicIcons.solidHalal), findsOneWidget);

    // Tap card to open detail sheet
    await tester.tap(find.byIcon(FlutterIslamicIcons.halal));
    await tester.pumpAndSettle();

    expect(find.text('Halal (Arabic)'), findsOneWidget);
    expect(find.text('Copy'), findsNWidgets(2));

    // Close bottom sheet and switch to UI Showcase tab
    await tester.tapAt(const Offset(10, 10));
    await tester.pumpAndSettle();

    await tester.tap(find.text('UI Showcase'));
    await tester.pumpAndSettle();

    expect(find.text('Prayer Times Card'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Quran Reader Toolbar'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Quran Reader Toolbar'), findsOneWidget);
  });
}
