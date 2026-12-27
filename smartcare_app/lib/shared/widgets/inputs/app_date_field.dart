import 'package:material_ui/material_ui.dart';

import 'app_text_field.dart';

/// Read-only field that opens a date picker.
///
/// ```dart
/// AppDateField(
///   label: 'Appointment date',
///   value: date,
///   firstDate: DateTime.now(),
///   onChanged: (d) => setState(() => date = d),
///   validator: (d) => d == null ? 'Select a date' : null,
/// )
/// ```
class AppDateField extends StatefulWidget {
  const AppDateField({
    super.key,
    required this.label,
    required this.onChanged,
    this.value,
    this.hint = 'Select date',
    this.firstDate,
    this.lastDate,
    this.validator,
    this.enabled = true,
  });

  final String label;
  final String hint;
  final DateTime? value;
  final ValueChanged<DateTime> onChanged;
  final DateTime? firstDate;
  final DateTime? lastDate;
  final String? Function(DateTime?)? validator;
  final bool enabled;

  @override
  State<AppDateField> createState() => _AppDateFieldState();
}

class _AppDateFieldState extends State<AppDateField> {
  static const _months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
  ];

  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: _format(widget.value));
  }

  @override
  void didUpdateWidget(covariant AppDateField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.value != widget.value) {
      _controller.text = _format(widget.value);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  String _format(DateTime? date) {
    if (date == null) return '';
    final day = date.day.toString().padLeft(2, '0');
    return '$day ${_months[date.month - 1]} ${date.year}';
  }

  Future<void> _pick() async {
    final first = widget.firstDate ?? DateTime(1900);
    final last = widget.lastDate ?? DateTime(2100);

    var initial = widget.value ?? DateTime.now();
    if (initial.isBefore(first)) initial = first;
    if (initial.isAfter(last)) initial = last;

    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: first,
      lastDate: last,
    );
    if (picked != null) widget.onChanged(picked);
  }

  @override
  Widget build(BuildContext context) {
    return AppTextField(
      controller: _controller,
      label: widget.label,
      hint: widget.hint,
      prefixIcon: Icons.calendar_today_rounded,
      suffixIcon: const Icon(Icons.keyboard_arrow_down_rounded),
      readOnly: true,
      enabled: widget.enabled,
      onTap: widget.enabled ? _pick : null,
      validator: (_) => widget.validator?.call(widget.value),
    );
  }
}
