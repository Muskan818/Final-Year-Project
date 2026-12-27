import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/theme_extensions.dart';
import '../../../shared/widgets/widgets.dart';
import '../../auth/domain/user_role.dart';
import '../../auth/presentation/controllers/auth_controller.dart';

/// Temporary home screen shown after sign-in, one per role.
///
/// It proves that authentication and role-based routing work. Replace each
/// route in `app_router.dart` with the real dashboard when it is built, then
/// delete this file.
class RoleHomePlaceholder extends ConsumerWidget {
  /// Creates the placeholder for the given [role].
  const RoleHomePlaceholder({super.key, required this.role});

  /// The role whose dashboard this stands in for.
  final UserRole role;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(authControllerProvider).value;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: Text('${role.label} dashboard')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconBadge(
                icon: Icons.check_rounded,
                color: theme.colorScheme.primary,
                size: 80,
                iconSize: 40,
                radius: 24,
              ),
              const SizedBox(height: 20),
              Text(
                'Signed in as ${session?.fullName ?? 'user'}',
                style: theme.textTheme.titleLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 6),
              Text(
                session?.email ?? '',
                style: theme.textTheme.bodyMedium
                    ?.copyWith(color: context.mutedText),
              ),
              const SizedBox(height: 28),
              AppButton(
                label: 'Sign out',
                variant: AppButtonVariant.outline,
                isFullWidth: false,
                icon: Icons.logout_rounded,
                onPressed: () =>
                    ref.read(authControllerProvider.notifier).signOut(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
