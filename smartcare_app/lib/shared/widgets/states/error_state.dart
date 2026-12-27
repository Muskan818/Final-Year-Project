import 'package:material_ui/material_ui.dart';

import '../../../core/theme/theme_extensions.dart';
import '../buttons/app_button.dart';
import '../cards/icon_badge.dart';

/// Shown when loading fails. Always offer a retry where possible.
class ErrorState extends StatelessWidget {
  const ErrorState({
    super.key,
    this.title = 'Something went wrong',
    this.message = 'Please try again in a moment.',
    this.icon = Icons.error_outline_rounded,
    this.onRetry,
    this.retryLabel = 'Try again',
  });

  /// Preset for connectivity problems.
  const ErrorState.network({Key? key, VoidCallback? onRetry})
      : this(
          key: key,
          title: 'No connection',
          message: 'Check your internet connection and try again.',
          icon: Icons.wifi_off_rounded,
          onRetry: onRetry,
        );

  final String title;
  final String message;
  final IconData icon;
  final VoidCallback? onRetry;
  final String retryLabel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconBadge(
              icon: icon,
              color: theme.colorScheme.error,
              size: 88,
              iconSize: 40,
              radius: 28,
            ),
            const SizedBox(height: 20),
            Text(
              title,
              style: theme.textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              message,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: context.mutedText,
              ),
              textAlign: TextAlign.center,
            ),
            if (onRetry != null) ...[
              const SizedBox(height: 24),
              AppButton(
                label: retryLabel,
                onPressed: onRetry,
                variant: AppButtonVariant.outline,
                size: AppButtonSize.medium,
                isFullWidth: false,
                icon: Icons.refresh_rounded,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
