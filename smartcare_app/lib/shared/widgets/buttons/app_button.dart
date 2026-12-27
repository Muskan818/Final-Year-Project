import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/text_theme.dart';
import '../../../core/theme/theme_extensions.dart';

enum AppButtonVariant {
  primary,
  secondary,
  tertiary,
  outline,
  text,
  cancel,
  delete,
  deleteOutline,
  success,
}

enum AppButtonSize { large, medium, small }

/// One button for the whole app. Pick the look with [variant].
///
/// ```dart
/// AppButton(label: 'Save', onPressed: save, isLoading: state.isLoading)
/// AppButton(label: 'Delete', variant: AppButtonVariant.delete, onPressed: ...)
/// ```
class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.size = AppButtonSize.large,
    this.icon,
    this.trailingIcon,
    this.isLoading = false,
    this.isFullWidth = true,
  });

  final String label;

  /// Pass null to show the disabled style.
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final AppButtonSize size;
  final IconData? icon;
  final IconData? trailingIcon;

  /// Shows a spinner and blocks taps while true.
  final bool isLoading;

  /// Full width by default. Set false inside a Row.
  final bool isFullWidth;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;
    final palette = _palette(isDark);
    final m = _metrics;

    // While loading, keep the normal colours but ignore taps.
    final VoidCallback? handler = isLoading ? () {} : onPressed;

    final Widget content = isLoading
        ? SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(
              strokeWidth: 2.2,
              color: palette.fg,
            ),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                Icon(icon, size: m.iconSize),
                const SizedBox(width: 8),
              ],
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (trailingIcon != null) ...[
                const SizedBox(width: 8),
                Icon(trailingIcon, size: m.iconSize),
              ],
            ],
          );

    final minimumSize = Size(isFullWidth ? double.infinity : 0, m.height);
    final padding = EdgeInsets.symmetric(horizontal: m.hPadding);
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
    );
    final textStyle = AppTextTheme.button.copyWith(fontSize: m.fontSize);
    final disabledBg = isDark ? AppColors.darkSurfaceAlt : AppColors.disabledButton;
    final disabledFg =
        isDark ? AppColors.darkTextFaint : AppColors.disabledButtonText;

    switch (variant) {
      case AppButtonVariant.outline:
      case AppButtonVariant.deleteOutline:
        return OutlinedButton(
          onPressed: handler,
          style: OutlinedButton.styleFrom(
            foregroundColor: palette.fg,
            disabledForegroundColor: disabledFg,
            backgroundColor: Colors.transparent,
            side: BorderSide(color: palette.border ?? palette.fg),
            minimumSize: minimumSize,
            padding: padding,
            shape: shape,
            textStyle: textStyle,
          ),
          child: content,
        );

      case AppButtonVariant.text:
        return TextButton(
          onPressed: handler,
          style: TextButton.styleFrom(
            foregroundColor: palette.fg,
            disabledForegroundColor: disabledFg,
            minimumSize: Size(isFullWidth ? double.infinity : 0, m.height),
            padding: padding,
            shape: shape,
            textStyle: textStyle,
          ),
          child: content,
        );

      default:
        return FilledButton(
          onPressed: handler,
          style: FilledButton.styleFrom(
            backgroundColor: palette.bg,
            foregroundColor: palette.fg,
            disabledBackgroundColor: disabledBg,
            disabledForegroundColor: disabledFg,
            elevation: 0,
            minimumSize: minimumSize,
            padding: padding,
            shape: shape,
            textStyle: textStyle,
          ),
          child: content,
        );
    }
  }

  ({double height, double fontSize, double hPadding, double iconSize})
      get _metrics {
    return switch (size) {
      AppButtonSize.large =>
        (height: 50, fontSize: 14, hPadding: 22, iconSize: 20),
      AppButtonSize.medium =>
        (height: 44, fontSize: 14, hPadding: 18, iconSize: 18),
      AppButtonSize.small =>
        (height: 36, fontSize: 13, hPadding: 14, iconSize: 16),
    };
  }

  ({Color bg, Color fg, Color? border}) _palette(bool isDark) {
    if (isDark) {
      return switch (variant) {
        AppButtonVariant.primary =>
          (bg: AppColors.darkPrimary, fg: AppColors.darkCanvas, border: null),
        AppButtonVariant.secondary => (
            bg: AppColors.darkPrimaryContainer,
            fg: AppColors.darkTextMain,
            border: null
          ),
        AppButtonVariant.tertiary => (
            bg: AppColors.darkSurfaceAlt,
            fg: AppColors.darkPrimary,
            border: null
          ),
        AppButtonVariant.outline => (
            bg: Colors.transparent,
            fg: AppColors.darkPrimary,
            border: AppColors.darkOutline
          ),
        AppButtonVariant.text =>
          (bg: Colors.transparent, fg: AppColors.darkPrimary, border: null),
        AppButtonVariant.cancel => (
            bg: AppColors.darkSurfaceAlt,
            fg: AppColors.darkTextMuted,
            border: null
          ),
        AppButtonVariant.delete =>
          (bg: AppColors.error, fg: Colors.white, border: null),
        AppButtonVariant.deleteOutline => (
            bg: Colors.transparent,
            fg: const Color(0xFFF87171),
            border: const Color(0xFFF87171)
          ),
        AppButtonVariant.success =>
          (bg: AppColors.success, fg: Colors.white, border: null),
      };
    }

    return switch (variant) {
      AppButtonVariant.primary => (
          bg: AppColors.primaryButton,
          fg: AppColors.primaryButtonText,
          border: null
        ),
      AppButtonVariant.secondary => (
          bg: AppColors.secondaryButton,
          fg: AppColors.secondaryButtonText,
          border: null
        ),
      AppButtonVariant.tertiary =>
        (bg: AppColors.mintLight, fg: AppColors.teal, border: null),
      AppButtonVariant.outline => (
          bg: AppColors.outlinedButton,
          fg: AppColors.outlinedButtonText,
          border: AppColors.teal
        ),
      AppButtonVariant.text =>
        (bg: Colors.transparent, fg: AppColors.teal, border: null),
      AppButtonVariant.cancel => (
          bg: AppColors.cancelButton,
          fg: AppColors.cancelButtonText,
          border: null
        ),
      AppButtonVariant.delete => (
          bg: AppColors.deleteButton,
          fg: AppColors.deleteButtonText,
          border: null
        ),
      AppButtonVariant.deleteOutline =>
        (bg: Colors.white, fg: AppColors.error, border: AppColors.error),
      AppButtonVariant.success =>
        (bg: AppColors.success, fg: Colors.white, border: null),
    };
  }
}
