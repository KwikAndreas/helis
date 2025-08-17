import 'package:flutter/material.dart';
import '../models/prediction.dart';
import '../services/calculator.dart';
import 'priority_chip.dart';

class TipCard extends StatelessWidget {
  final EnergyTip tip;

  const TipCard({super.key, required this.tip});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(theme),
            const SizedBox(height: 8),
            _buildDescription(theme),
            const SizedBox(height: 12),
            _buildSavingsInfo(theme),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(ThemeData theme) {
    return Row(
      children: [
        Expanded(
          child: Text(
            tip.title,
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
          ),
        ),
        PriorityChip(priority: tip.priority),
      ],
    );
  }

  Widget _buildDescription(ThemeData theme) {
    return Text(
      tip.description,
      style: TextStyle(color: theme.colorScheme.onSurfaceVariant, height: 1.4),
    );
  }

  Widget _buildSavingsInfo(ThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: theme.colorScheme.primaryContainer.withOpacity(0.3),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(
            Icons.savings_outlined,
            size: 18,
            color: theme.colorScheme.primary,
          ),
          const SizedBox(width: 8),
          Text(
            '~${tip.estimatedMonthlySavingsKWh.toStringAsFixed(1)} kWh/bulan',
            style: TextStyle(
              fontWeight: FontWeight.w500,
              color: theme.colorScheme.primary,
            ),
          ),
          const SizedBox(width: 16),
          Text(
            EnergyCalculator.formatCurrency(
              tip.estimatedMonthlySavingsCurrency,
            ),
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: theme.colorScheme.primary,
            ),
          ),
        ],
      ),
    );
  }
}
