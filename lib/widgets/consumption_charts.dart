import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../models/appliance.dart';
import '../config/app_constants.dart';

class ConsumptionCharts extends StatelessWidget {
  final double dailyKWh;
  final double monthlyKWh;
  final List<Appliance> items;
  final double? afterDailyKWh;
  final double? afterMonthlyKWh;

  const ConsumptionCharts({
    super.key,
    required this.dailyKWh,
    required this.monthlyKWh,
    required this.items,
    this.afterDailyKWh,
    this.afterMonthlyKWh,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final showAfter = afterDailyKWh != null && afterMonthlyKWh != null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildHeader(theme),
        const SizedBox(height: 16),
        _buildBarChart(context, theme, showAfter),
        const SizedBox(height: 24),
        _buildPieChart(context, theme),
      ],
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
            Icons.bar_chart,
            color: theme.colorScheme.onPrimaryContainer,
            size: 20,
          ),
        ),
        const SizedBox(width: 12),
        const Text(
          'Grafik Konsumsi Energi',
          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 18),
        ),
      ],
    );
  }

  Widget _buildBarChart(BuildContext context, ThemeData theme, bool showAfter) {
    final maxY = [
      dailyKWh,
      monthlyKWh,
      if (showAfter) afterDailyKWh!,
      if (showAfter) afterMonthlyKWh!,
    ].fold<double>(0, (m, v) => v > m ? v : m);
    final yMax = maxY * 1.15 + 0.01;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 200,
              child: BarChart(
                BarChartData(
                  maxY: yMax,
                  gridData: FlGridData(
                    show: true,
                    drawVerticalLine: false,
                    horizontalInterval: yMax / 5,
                    getDrawingHorizontalLine: (value) => FlLine(
                      color: theme.colorScheme.outline.withOpacity(0.2),
                      strokeWidth: 1,
                    ),
                  ),
                  borderData: FlBorderData(show: false),
                  titlesData: _buildTitlesData(theme, yMax),
                  barGroups: _buildBarGroups(theme, showAfter),
                ),
              ),
            ),
            const SizedBox(height: 16),
            if (showAfter) _buildLegend(theme),
          ],
        ),
      ),
    );
  }

  FlTitlesData _buildTitlesData(ThemeData theme, double yMax) {
    return FlTitlesData(
      leftTitles: AxisTitles(
        sideTitles: SideTitles(
          showTitles: true,
          reservedSize: 50,
          interval: yMax / 5,
          getTitlesWidget: (value, meta) => Padding(
            padding: const EdgeInsets.only(right: 8),
            child: Text(
              '${value.toStringAsFixed(0)}',
              style: TextStyle(
                color: theme.colorScheme.onSurfaceVariant,
                fontSize: 12,
              ),
            ),
          ),
        ),
      ),
      rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
      topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
      bottomTitles: AxisTitles(
        sideTitles: SideTitles(
          showTitles: true,
          getTitlesWidget: (value, meta) {
            String text;
            switch (value.toInt()) {
              case 0:
                text = 'Harian (kWh)';
                break;
              case 1:
                text = 'Bulanan (kWh)';
                break;
              default:
                return const SizedBox.shrink();
            }
            return Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(
                text,
                style: TextStyle(
                  color: theme.colorScheme.onSurfaceVariant,
                  fontWeight: FontWeight.w500,
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  List<BarChartGroupData> _buildBarGroups(ThemeData theme, bool showAfter) {
    return [
      BarChartGroupData(
        x: 0,
        barsSpace: 8,
        barRods: [
          BarChartRodData(
            toY: dailyKWh,
            color: theme.colorScheme.primary,
            width: 16,
            borderRadius: BorderRadius.circular(8),
          ),
          if (showAfter)
            BarChartRodData(
              toY: afterDailyKWh!,
              color: theme.colorScheme.tertiary,
              width: 16,
              borderRadius: BorderRadius.circular(8),
            ),
        ],
      ),
      BarChartGroupData(
        x: 1,
        barsSpace: 8,
        barRods: [
          BarChartRodData(
            toY: monthlyKWh,
            color: theme.colorScheme.primary,
            width: 16,
            borderRadius: BorderRadius.circular(8),
          ),
          if (showAfter)
            BarChartRodData(
              toY: afterMonthlyKWh!,
              color: theme.colorScheme.tertiary,
              width: 16,
              borderRadius: BorderRadius.circular(8),
            ),
        ],
      ),
    ];
  }

  Widget _buildLegend(ThemeData theme) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _LegendDot(color: theme.colorScheme.primary, label: 'Sebelum'),
        const SizedBox(width: 16),
        _LegendDot(color: theme.colorScheme.tertiary, label: 'Setelah'),
      ],
    );
  }

  Widget _buildPieChart(BuildContext context, ThemeData theme) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Distribusi Konsumsi per Perangkat',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 200,
              child: PieChart(
                PieChartData(
                  sectionsSpace: 2,
                  centerSpaceRadius: 30,
                  sections: _buildPieSections(context),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<PieChartSectionData> _buildPieSections(BuildContext context) {
    final total = dailyKWh;
    if (total <= 0) {
      return [
        PieChartSectionData(value: 1, title: '0', color: Colors.grey.shade300),
      ];
    }

    final palette = AppConstants.chartColorHex
        .map((hex) => Color(int.parse('0xFF${hex.substring(1)}')))
        .toList();

    return items.asMap().entries.map((e) {
      final i = e.key;
      final item = e.value;
      final value = item.dailyKWh;
      final percentage = (value / total * 100).clamp(0, 100).toStringAsFixed(0);

      return PieChartSectionData(
        color: palette[i % palette.length],
        value: value,
        title: value <= 0 ? '' : '${item.name}\n$percentage%',
        radius: 60,
        titleStyle: const TextStyle(fontSize: 10),
      );
    }).toList();
  }
}

class _LegendDot extends StatelessWidget {
  final Color color;
  final String label;

  const _LegendDot({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Text(label),
      ],
    );
  }
}
