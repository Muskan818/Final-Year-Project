import 'package:material_ui/material_ui.dart';

import '../buttons/app_button.dart';

/// Generic confirmation dialog. Returns true if the user confirmed.
Future<bool> showConfirmDialog(
  BuildContext context, {
  required String title,
  required String message,
  String confirmLabel = 'Confirm',
  String cancelLabel = 'Cancel',
  bool isDestructive = false,
}) async {
  final result = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(title),
      content: Text(message),
      actionsPadding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
      actions: [
        Row(
          children: [
            Expanded(
              child: AppButton(
                label: cancelLabel,
                variant: AppButtonVariant.cancel,
                size: AppButtonSize.medium,
                onPressed: () => Navigator.of(ctx).pop(false),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: AppButton(
                label: confirmLabel,
                variant: isDestructive
                    ? AppButtonVariant.delete
                    : AppButtonVariant.primary,
                size: AppButtonSize.medium,
                onPressed: () => Navigator.of(ctx).pop(true),
              ),
            ),
          ],
        ),
      ],
    ),
  );
  return result ?? false;
}

/// Delete confirmation, as required for important data.
///
/// ```dart
/// if (await showDeleteDialog(context, itemName: 'this medicine')) { ... }
/// ```
Future<bool> showDeleteDialog(
  BuildContext context, {
  required String itemName,
  String? message,
}) {
  return showConfirmDialog(
    context,
    title: 'Delete $itemName?',
    message: message ?? 'This action cannot be undone.',
    confirmLabel: 'Delete',
    isDestructive: true,
  );
}
