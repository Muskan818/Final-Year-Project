import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/theme_extensions.dart';

/// A horizontal divider with a centered label, e.g. "or".
///
/// Used between the email form and the Google button.
class OrDivider extends StatelessWidget {
  /// Creates the divider with the given [label].
  const OrDivider({super.key, this.label = 'or'});

  /// Text shown in the middle of the divider.
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(child: Divider()),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            label,
            style: Theme.of(context)
                .textTheme
                .bodySmall
                ?.copyWith(color: context.faintText),
          ),
        ),
        const Expanded(child: Divider()),
      ],
    );
  }
}
