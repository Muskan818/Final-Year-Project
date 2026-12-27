import 'package:material_ui/material_ui.dart';

import 'app_card.dart';
import 'icon_badge.dart';

/// Dashboard summary tile, e.g. "3 / Medicines today".
class StatCard extends StatelessWidget {
  const StatCard({
    super.key,
    required this.icon,
    required this.iconColor,
    required this.value,
    required this.label,
    this.iconBackground,
    this.onTap,
  });

  final IconData icon;
  final Color iconColor;
  final Color? iconBackground;
  final String value;
  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return AppCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          IconBadge(icon: icon, color: iconColor, background: iconBackground),
          const SizedBox(height: 12),
          Text(value, style: text.headlineSmall),
          const SizedBox(height: 2),
          Text(label, style: text.bodySmall),
        ],
      ),
    );
  }
}
