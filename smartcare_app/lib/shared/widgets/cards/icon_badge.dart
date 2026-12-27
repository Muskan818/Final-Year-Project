import 'package:material_ui/material_ui.dart';

import '../../../core/theme/theme_extensions.dart';

/// Rounded square with an icon, used for feature colours
/// (medicine, appointment, condition, document, expense, family, QR).
///
/// ```dart
/// IconBadge(icon: Icons.medication_rounded,
///   color: AppColors.medicine, background: AppColors.medicineBg)
/// ```
class IconBadge extends StatelessWidget {
  const IconBadge({
    super.key,
    required this.icon,
    required this.color,
    this.background,
    this.size = 44,
    this.iconSize = 22,
    this.radius = 12,
  });

  final IconData icon;
  final Color color;

  /// Light-mode background. In dark mode a tint of [color] is used instead.
  final Color? background;
  final double size;
  final double iconSize;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final bg = context.isDark
        ? color.withValues(alpha: 0.2)
        : (background ?? color.withValues(alpha: 0.12));

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(radius),
      ),
      child: Icon(icon, color: color, size: iconSize),
    );
  }
}
