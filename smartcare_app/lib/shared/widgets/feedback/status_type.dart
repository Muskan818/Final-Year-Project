import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';

/// Shared status vocabulary for snackbars, banners and badges.
enum StatusType { success, error, warning, info, neutral }

extension StatusTypeStyle on StatusType {
  Color get accent => switch (this) {
        StatusType.success => AppColors.success,
        StatusType.error => AppColors.error,
        StatusType.warning => AppColors.warning,
        StatusType.info => AppColors.info,
        StatusType.neutral => AppColors.grey,
      };

  Color background(bool isDark) {
    if (isDark) {
      // Solid colour (not transparent) so snackbars never show content behind.
      return Color.alphaBlend(
        accent.withValues(alpha: 0.18),
        AppColors.darkSurface,
      );
    }
    return switch (this) {
      StatusType.success => AppColors.successBg,
      StatusType.error => AppColors.errorBg,
      StatusType.warning => AppColors.warningBg,
      StatusType.info => AppColors.infoBg,
      StatusType.neutral => AppColors.greyLight,
    };
  }

  Color foreground(bool isDark) {
    if (isDark) return Color.lerp(accent, Colors.white, 0.45)!;
    return switch (this) {
      StatusType.success => AppColors.successText,
      StatusType.error => AppColors.errorText,
      StatusType.warning => AppColors.warningText,
      StatusType.info => AppColors.infoText,
      StatusType.neutral => AppColors.greyDark,
    };
  }

  IconData get icon => switch (this) {
        StatusType.success => Icons.check_circle_rounded,
        StatusType.error => Icons.error_rounded,
        StatusType.warning => Icons.warning_amber_rounded,
        StatusType.info => Icons.info_rounded,
        StatusType.neutral => Icons.circle_outlined,
      };
}
