import 'package:material_ui/material_ui.dart';

import '../../../core/theme/theme_extensions.dart';
import 'status_type.dart';

/// Small pill for statuses: Taken / Missed / Pending / Approved / Expired...
class StatusBadge extends StatelessWidget {
  const StatusBadge({
    super.key,
    required this.label,
    this.type = StatusType.neutral,
    this.icon,
    this.showIcon = false,
  });

  final String label;
  final StatusType type;

  /// Custom icon. Overrides the default icon for [type].
  final IconData? icon;

  /// Show the default icon for [type] when [icon] is not given.
  final bool showIcon;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;
    final fg = type.foreground(isDark);
    final iconData = icon ?? (showIcon ? type.icon : null);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: type.background(isDark),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (iconData != null) ...[
            Icon(iconData, size: 14, color: fg),
            const SizedBox(width: 4),
          ],
          Text(
            label,
            style: TextStyle(
              color: fg,
              fontSize: 12,
              fontWeight: FontWeight.w600,
              height: 1.2,
            ),
          ),
        ],
      ),
    );
  }
}
