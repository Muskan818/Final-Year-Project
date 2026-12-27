import 'package:material_ui/material_ui.dart';

import '../../../../shared/widgets/widgets.dart';

/// "Continue with Google" button.
///
/// Uses a placeholder icon. Before release, replace it with Google's official
/// "G" logo asset and follow Google's sign-in branding guidelines.
class GoogleButton extends StatelessWidget {
  /// Creates the button.
  const GoogleButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
  });

  /// Button text, e.g. "Continue with Google".
  final String label;

  /// Called when tapped. Pass null to disable.
  final VoidCallback? onPressed;

  /// Shows a spinner and ignores taps.
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return AppButton(
      label: label,
      icon: Icons.g_mobiledata_rounded,
      variant: AppButtonVariant.outline,
      isLoading: isLoading,
      onPressed: onPressed,
    );
  }
}
