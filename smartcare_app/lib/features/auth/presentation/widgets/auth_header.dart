import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/theme_extensions.dart';
import '../../../../shared/widgets/widgets.dart';
import 'app_logo.dart';

/// Title block at the top of an authentication screen: a logo or icon badge,
/// a heading and a short supporting sentence.
class AuthHeader extends StatelessWidget {
  /// Creates a header.
  ///
  /// Provide [icon] for an icon badge, or set [showLogo] to show the
  /// SmartCare logo instead (used on the login screen).
  const AuthHeader({
    super.key,
    required this.title,
    required this.subtitle,
    this.icon,
    this.showLogo = false,
  });

  /// Main heading, e.g. "Welcome back".
  final String title;

  /// Supporting text under the heading.
  final String subtitle;

  /// Icon for the badge shown above the heading.
  final IconData? icon;

  /// Shows [AppLogo] instead of an icon badge.
  final bool showLogo;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (showLogo)
          const AppLogo(size: 60)
        else if (icon != null)
          IconBadge(
            icon: icon!,
            color: theme.colorScheme.primary,
            size: 56,
            iconSize: 28,
            radius: 16,
          ),
        const SizedBox(height: 20),
        Text(title, style: theme.textTheme.headlineMedium),
        const SizedBox(height: 8),
        Text(
          subtitle,
          style: theme.textTheme.bodyMedium?.copyWith(color: context.mutedText),
        ),
        const SizedBox(height: 28),
      ],
    );
  }
}
