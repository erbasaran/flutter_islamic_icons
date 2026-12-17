import 'package:flutter/widgets.dart';

/// A convenience [StatelessWidget] wrapper around Flutter's [Icon] for
/// rendering glyphs from [FlutterIslamicIcons].
///
/// Supports both direct usage and active/inactive Regular ↔ Solid state
/// toggling via [IslamicIcon.toggle] while remaining 100% compatible with
/// Flutter's `--tree-shake-icons` optimization.
///
/// ```dart
/// // Direct usage
/// const IslamicIcon(FlutterIslamicIcons.mosque, size: 28);
///
/// // Toggle cleanly between Regular and Solid variants
/// IslamicIcon.toggle(
///   regular: FlutterIslamicIcons.mosque,
///   solid: FlutterIslamicIcons.solidMosque,
///   isSolid: isSelected,
///   size: 26,
/// );
/// ```
class IslamicIcon extends StatelessWidget {
  /// Creates an [IslamicIcon] displaying [icon].
  const IslamicIcon(
    this.icon, {
    super.key,
    this.size,
    this.color,
    this.semanticLabel,
    this.textDirection,
    this.shadows,
    this.applyTextScaling,
  });

  /// Creates an [IslamicIcon] that displays [solid] when [isSolid] is `true`,
  /// and [regular] otherwise.
  ///
  /// Because both [IconData] constants are supplied directly at the call site,
  /// Flutter's `--tree-shake-icons` build flag continues to remove unused glyphs.
  const IslamicIcon.toggle({
    super.key,
    required IconData regular,
    required IconData solid,
    required bool isSolid,
    this.size,
    this.color,
    this.semanticLabel,
    this.textDirection,
    this.shadows,
    this.applyTextScaling,
  }) : icon = isSolid ? solid : regular;

  /// The [IconData] glyph to display.
  final IconData icon;

  /// The logical pixel size of the icon square.
  final double? size;

  /// The color to use when drawing the icon.
  final Color? color;

  /// Semantic label for accessibility tools (TalkBack / VoiceOver).
  final String? semanticLabel;

  /// The text direction to use for rendering the icon.
  final TextDirection? textDirection;

  /// Optional list of [Shadow]s drawn beneath the icon.
  final List<Shadow>? shadows;

  /// Whether to scale the icon size according to the ambient text scaler.
  final bool? applyTextScaling;

  @override
  Widget build(BuildContext context) {
    return Icon(
      icon,
      size: size,
      color: color,
      semanticLabel: semanticLabel,
      textDirection: textDirection,
      shadows: shadows,
      applyTextScaling: applyTextScaling,
    );
  }
}
