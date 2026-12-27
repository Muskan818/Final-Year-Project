import 'package:material_ui/material_ui.dart';

import '../../../core/theme/theme_extensions.dart';
import '../buttons/app_button.dart';
import '../cards/icon_badge.dart';

/// Shown when a list has no data yet.
///
/// ```dart
/// EmptyState(
///   icon: Icons.medication_rounded,
///   iconColor: AppColors.medicine,
///   title: 'No medicines yet',
///   message: 'Add your first medicine to start reminders.',
///   actionLabel: 'Add medicine',
///   onAction: () {},
/// )
/// ```
class EmptyState extends StatelessWidget {
  const EmptyState({
    super.key,
    required this.title,
    this.message,
    this.icon = Icons.inbox_rounded,
    this.iconColor,
    this.actionLabel,
    this.onAction,
  });

  final String title;
  final String? message;
  final IconData icon;
  final Color? iconColor;
  final String? actionLabel;
  final VoidCallback? onAction;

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
              color: iconColor ?? theme.colorScheme.primary,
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
            if (message != null) ...[
              const SizedBox(height: 8),
              Text(
                message!,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: context.mutedText,
                ),
                textAlign: TextAlign.center,
              ),
            ],
            if (actionLabel != null && onAction != null) ...[
              const SizedBox(height: 24),
              AppButton(
                label: actionLabel!,
                onPressed: onAction,
                size: AppButtonSize.medium,
                isFullWidth: false,
                icon: Icons.add_rounded,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
