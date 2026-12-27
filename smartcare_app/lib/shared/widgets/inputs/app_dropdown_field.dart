import 'package:material_ui/material_ui.dart';

/// Themed dropdown.
///
/// ```dart
/// AppDropdownField<String>(
///   label: 'Dosage form',
///   items: const ['Tablet', 'Capsule', 'Syrup'],
///   itemLabel: (e) => e,
///   value: form,
///   onChanged: (v) => setState(() => form = v),
/// )
/// ```
///
/// Note: uses `initialValue` (Flutter 3.33+). On an older Flutter SDK,
/// rename `initialValue:` to `value:` below.
class AppDropdownField<T> extends StatelessWidget {
  const AppDropdownField({
    super.key,
    required this.items,
    required this.itemLabel,
    required this.onChanged,
    this.value,
    this.label,
    this.hint,
    this.prefixIcon,
    this.validator,
    this.enabled = true,
  });

  final List<T> items;
  final String Function(T item) itemLabel;
  final ValueChanged<T?>? onChanged;
  final T? value;
  final String? label;
  final String? hint;
  final IconData? prefixIcon;
  final String? Function(T?)? validator;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<T>(
      // Rebuild when the parent changes the selected value.
      key: ValueKey(value),
      initialValue: value,
      isExpanded: true,
      borderRadius: BorderRadius.circular(12),
      icon: const Icon(Icons.keyboard_arrow_down_rounded),
      validator: validator,
      onChanged: enabled ? onChanged : null,
      items: [
        for (final item in items)
          DropdownMenuItem<T>(
            value: item,
            child: Text(itemLabel(item), overflow: TextOverflow.ellipsis),
          ),
      ],
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: prefixIcon == null ? null : Icon(prefixIcon, size: 20),
      ),
    );
  }
}
