/// A comprehensive, tree-shakeable collection of 376 Islamic icons for Flutter
/// (188 concepts, each available in Regular outline and Solid filled styles).
///
/// ```dart
/// import 'package:flutter/widgets.dart';
/// import 'package:flutter_islamic_icons/flutter_islamic_icons.dart';
///
/// const Icon(FlutterIslamicIcons.mosque);
/// const Icon(FlutterIslamicIcons.solidMosque);
///
/// // Or toggle between Regular & Solid effortlessly:
/// IslamicIcon.toggle(
///   regular: FlutterIslamicIcons.mosque,
///   solid: FlutterIslamicIcons.solidMosque,
///   isSolid: isSelected,
/// );
/// ```
///
/// For runtime icon browsing, category filtering, multilingual search, or
/// dynamic style switching, import `package:flutter_islamic_icons/catalog.dart`.
library;

export 'src/flutter_islamic_icons_data.dart';
export 'src/islamic_icon.dart';
