import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';

/// The SmartCare logo mark.
///
/// This is a placeholder drawn with an icon. When the real logo asset is
/// ready, replace the [Icon] below with `Image.asset(...)` or `SvgPicture`
/// and every screen updates automatically.
class AppLogo extends StatelessWidget {
  /// Creates the logo with the given [size].
  ///
  /// Set [onDark] to true when placing it on the teal splash background.
  const AppLogo({super.key, this.size = 72, this.onDark = false});

  /// Width and height of the logo square, in logical pixels.
  final double size;

  /// Uses a translucent white style suited to dark/teal backgrounds.
  final bool onDark;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        gradient: onDark
            ? null
            : const LinearGradient(
                colors: AppColors.brandGradient,
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
        color: onDark ? Colors.white.withValues(alpha: 0.16) : null,
        borderRadius: BorderRadius.circular(size * 0.3),
        border: onDark
            ? Border.all(color: Colors.white.withValues(alpha: 0.35))
            : null,
      ),
      child: Icon(
        Icons.health_and_safety_rounded,
        color: Colors.white,
        size: size * 0.55,
      ),
    );
  }
}
