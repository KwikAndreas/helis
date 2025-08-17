import 'package:flutter/material.dart';
import '../services/calculator.dart';

class EfficiencySummary extends StatelessWidget {
  final double baselineMonthlyKWh;
  final double baselineMonthlyCost;
  final double totalSavingsKWh;
  final double totalSavingsCurrency;
  final double afterMonthlyKWh;
  final double afterMonthlyCost;
  final double percentSaved; // 0..1

  const EfficiencySummary({
    super.key,
    required this.baselineMonthlyKWh,
    required this.baselineMonthlyCost,
    required this.totalSavingsKWh,
    required this.totalSavingsCurrency,
    required this.afterMonthlyKWh,
    required this.afterMonthlyCost,
    required this.percentSaved,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(theme),
            const SizedBox(height: 24),
            _buildMetrics(context),
            const SizedBox(height: 24),
            _buildProgressIndicator(theme),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(ThemeData theme) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: theme.colorScheme.primaryContainer,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            Icons.analytics,
            color: theme.colorScheme.onPrimaryContainer,
            size: 20,
          ),
        ),
        const SizedBox(width: 12),
        const Text(
          'Ringkasan Efisiensi',
          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 18),
        ),
      ],
    );
  }

  Widget _buildMetrics(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _buildMetricCard(
                context,
                'Konsumsi Saat Ini',
                '${baselineMonthlyKWh.toStringAsFixed(1)} kWh',
                EnergyCalculator.formatCurrency(baselineMonthlyCost),
                Icons.electrical_services,
                theme.colorScheme.errorContainer,
                theme.colorScheme.onErrorContainer,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildMetricCard(
                context,
                'Setelah Optimasi',
                '${afterMonthlyKWh.toStringAsFixed(1)} kWh',
                EnergyCalculator.formatCurrency(afterMonthlyCost),
                Icons.eco,
                theme.colorScheme.primaryContainer,
                theme.colorScheme.onPrimaryContainer,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        _buildSavingsCard(context),
      ],
    );
  }

  Widget _buildMetricCard(
    BuildContext context,
    String title,
    String primaryValue,
    String secondaryValue,
    IconData icon,
    Color backgroundColor,
    Color foregroundColor,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: foregroundColor, size: 18),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    color: foregroundColor,
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            primaryValue,
            style: TextStyle(
              color: foregroundColor,
              fontWeight: FontWeight.w700,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            secondaryValue,
            style: TextStyle(
              color: foregroundColor.withOpacity(0.8),
              fontWeight: FontWeight.w500,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSavingsCard(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.colorScheme.secondaryContainer,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.savings,
                color: theme.colorScheme.onSecondaryContainer,
                size: 18,
              ),
              const SizedBox(width: 8),
              Text(
                'Total Penghematan Bulanan',
                style: TextStyle(
                  color: theme.colorScheme.onSecondaryContainer,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${totalSavingsKWh.toStringAsFixed(1)} kWh',
                    style: TextStyle(
                      color: theme.colorScheme.onSecondaryContainer,
                      fontWeight: FontWeight.w700,
                      fontSize: 18,
                    ),
                  ),
                  Text(
                    'Energi tersimpan',
                    style: TextStyle(
                      color: theme.colorScheme.onSecondaryContainer.withOpacity(
                        0.7,
                      ),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
              const Spacer(),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    EnergyCalculator.formatCurrency(totalSavingsCurrency),
                    style: TextStyle(
                      color: theme.colorScheme.onSecondaryContainer,
                      fontWeight: FontWeight.w700,
                      fontSize: 18,
                    ),
                  ),
                  Text(
                    'Biaya tersimpan',
                    style: TextStyle(
                      color: theme.colorScheme.onSecondaryContainer.withOpacity(
                        0.7,
                      ),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildProgressIndicator(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Potensi Penghematan',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            Text(
              '${(percentSaved * 100).toStringAsFixed(1)}%',
              style: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 18,
                color: theme.colorScheme.primary,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: LinearProgressIndicator(
            value: percentSaved,
            minHeight: 12,
            backgroundColor: theme.colorScheme.surfaceVariant,
            valueColor: AlwaysStoppedAnimation<Color>(
              theme.colorScheme.primary,
            ),
          ),
        ),
      ],
    );
  }
}
