import 'package:material_ui/material_ui.dart';

import '../../../core/theme/theme_extensions.dart';
import 'app_card.dart';
import 'icon_badge.dart';

/// Standard list row card: leading icon, title, subtitle, trailing widget.
/// Use for medicines, appointments, conditions, documents, expenses, etc.
///
/// ```dart
/// AppListCard(
///   leadingIcon: Icons.medication_rounded,
///   iconColor: AppColors.medicine,
///   iconBackground: AppColors.medicineBg,
///   title: 'Metformin 500 mg',
///   subtitle: 'Twice daily',
///   trailing: StatusBadge(label: 'Taken', type: StatusType.success),
///   onTap: () {},
/// )
/// ```
class AppListCard extends StatelessWidget {
  const AppListCard({
    super.key,
    required this.title,
    this.subtitle,
    this.leadingIcon,
    this.iconColor,
    this.iconBackground,
    this.leading,
    this.trailing,
    this.onTap,
    this.margin,
  });

  final String title;
  final String? subtitle;
  final IconData? leadingIcon;
  final Color? iconColor;
  final Color? iconBackground;

  /// Custom leading widget. Overrides [leadingIcon].
  final Widget? leading;

  /// Defaults to a chevron when [onTap] is set.
  final Widget? trailing;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry? margin;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final Widget? lead = leading ??
        (leadingIcon == null
            ? null
            : IconBadge(
                icon: leadingIcon!,
                color: iconColor ?? theme.colorScheme.primary,
                background: iconBackground,
              ));

    final Widget? end = trailing ??
        (onTap != null
            ? Icon(Icons.chevron_right_rounded, color: context.faintText)
            : null);

    return AppCard(
      onTap: onTap,
      margin: margin,
      child: Row(
        children: [
          if (lead != null) ...[lead, const SizedBox(width: 14)],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  title,
                  style: theme.textTheme.titleMedium,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    subtitle!,
                    style: theme.textTheme.bodySmall,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ],
            ),
          ),
          if (end != null) ...[const SizedBox(width: 8), end],
        ],
      ),
    );
  }
}
