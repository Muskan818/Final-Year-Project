import 'package:material_ui/material_ui.dart';

import '../../../core/theme/theme_extensions.dart';
import 'status_type.dart';

/// Colour-coded snackbars.
///
/// ```dart
/// AppSnackBar.success(context, 'Medicine saved');
/// AppSnackBar.error(context, 'Could not sync', actionLabel: 'Retry', onAction: sync);
/// ```
abstract final class AppSnackBar {
  static void success(
    BuildContext context,
    String message, {
    String? actionLabel,
    VoidCallback? onAction,
  }) =>
      _show(context, message, StatusType.success,
          actionLabel: actionLabel, onAction: onAction);

  static void error(
    BuildContext context,
    String message, {
    String? actionLabel,
    VoidCallback? onAction,
  }) =>
      _show(context, message, StatusType.error,
          actionLabel: actionLabel,
          onAction: onAction,
          duration: const Duration(seconds: 5));

  static void warning(
    BuildContext context,
    String message, {
    String? actionLabel,
    VoidCallback? onAction,
  }) =>
      _show(context, message, StatusType.warning,
          actionLabel: actionLabel, onAction: onAction);

  static void info(
    BuildContext context,
    String message, {
    String? actionLabel,
    VoidCallback? onAction,
  }) =>
      _show(context, message, StatusType.info,
          actionLabel: actionLabel, onAction: onAction);

  static void _show(
    BuildContext context,
    String message,
    StatusType type, {
    String? actionLabel,
    VoidCallback? onAction,
    Duration duration = const Duration(seconds: 4),
  }) {
    final isDark = context.isDark;
    final fg = type.foreground(isDark);

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          backgroundColor: type.background(isDark),
          duration: duration,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(color: type.accent.withValues(alpha: 0.35)),
          ),
          content: Row(
            children: [
              Icon(type.icon, color: fg, size: 20),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  message,
                  style: TextStyle(
                    color: fg,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          action: actionLabel == null
              ? null
              : SnackBarAction(
                  label: actionLabel,
                  textColor: fg,
                  onPressed: onAction ?? () {},
                ),
        ),
      );
  }
}
