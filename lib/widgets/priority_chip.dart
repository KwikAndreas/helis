import 'package:flutter/material.dart';

class PriorityChip extends StatelessWidget {
  final String priority; // High | Medium | Low

  const PriorityChip({super.key, required this.priority});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final (bg, fg, label, icon) = _getPriorityStyle(theme, priority);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: fg),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              color: fg,
              fontWeight: FontWeight.w600,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  (Color, Color, String, IconData) _getPriorityStyle(
    ThemeData theme,
    String priority,
  ) {
    final p = priority.toLowerCase();

    switch (p) {
      case 'high':
        return (
          theme.colorScheme.errorContainer,
          theme.colorScheme.onErrorContainer,
          'High',
          Icons.priority_high,
        );
      case 'low':
        return (
          theme.colorScheme.tertiaryContainer,
          theme.colorScheme.onTertiaryContainer,
          'Low',
          Icons.low_priority,
        );
      default:
        return (
          theme.colorScheme.secondaryContainer,
          theme.colorScheme.onSecondaryContainer,
          'Medium',
          Icons.remove,
        );
    }
  }
}
