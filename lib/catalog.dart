/// Optional runtime catalog for browsing, searching, filtering by category,
/// and switching between Regular and Solid styles in [FlutterIslamicIcons].
///
/// This library is kept separate from `flutter_islamic_icons.dart` so apps
/// that only reference individual `FlutterIslamicIcons.*` constants retain
/// full Flutter `--tree-shake-icons` optimization.
library;

export 'src/flutter_islamic_icons_data.dart';
export 'src/islamic_icon.dart';
export 'src/islamic_icons_catalog.dart';
