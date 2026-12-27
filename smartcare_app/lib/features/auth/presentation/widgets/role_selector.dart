import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/theme_extensions.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../domain/user_role.dart';

/// Lets a new user choose which kind of account to create.
///
/// Only roles in [UserRole.selfRegisterRoles] are listed. Administrators are
/// never self-registered.
class RoleSelector extends StatelessWidget {
  /// Creates the selector.
  const RoleSelector({
    super.key,
    required this.selected,
    required this.onChanged,
    this.enabled = true,
  });

  /// The currently chosen role.
  final UserRole selected;

  /// Called when the user taps a different role.
  final ValueChanged<UserRole> onChanged;

  /// Set false to block changes (for example while submitting).
  final bool enabled;

  /// Icon shown for each [role].
  IconData _iconFor(UserRole role) {
    return switch (role) {
      UserRole.patient => Icons.person_rounded,
      UserRole.caregiver => Icons.family_restroom_rounded,
      UserRole.healthcareViewer => Icons.medical_services_rounded,
      UserRole.admin => Icons.admin_panel_settings_rounded,
    };
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('I am joining as', style: theme.textTheme.titleSmall),
        const SizedBox(height: 10),
        for (final role in UserRole.selfRegisterRoles)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: AppCard(
              padding: const EdgeInsets.all(14),
              borderColor: role == selected ? primary : null,
              color: role == selected
                  ? primary.withValues(alpha: 0.06)
                  : null,
              onTap: enabled ? () => onChanged(role) : null,
              child: Row(
                children: [
                  IconBadge(
                    icon: _iconFor(role),
                    color: primary,
                    size: 40,
                    iconSize: 20,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(role.label, style: theme.textTheme.titleMedium),
                        const SizedBox(height: 2),
                        Text(
                          role.description,
                          style: theme.textTheme.bodySmall
                              ?.copyWith(color: context.mutedText),
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    role == selected
                        ? Icons.check_circle_rounded
                        : Icons.circle_outlined,
                    color: role == selected ? primary : context.faintText,
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
