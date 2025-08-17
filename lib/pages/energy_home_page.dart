import 'package:flutter/material.dart';
import 'dart:async';

import '../models/appliance.dart';
import '../models/prediction.dart';
import '../services/calculator.dart';
import '../services/gemini_service.dart';
import '../config/app_constants.dart';
import '../widgets/tariff_card.dart';
import '../widgets/section_header.dart';
import '../widgets/device_card.dart';
import '../widgets/efficiency_summary.dart';
import '../widgets/consumption_charts.dart';
import '../widgets/tip_card.dart';

class EnergyHomePage extends StatefulWidget {
  const EnergyHomePage({super.key, required this.title});
  final String title;

  @override
  State<EnergyHomePage> createState() => _EnergyHomePageState();
}

class _EnergyHomePageState extends State<EnergyHomePage> {
  final _formKey = GlobalKey<FormState>();
  final List<Appliance> _items = [
    Appliance(name: 'Lampu LED', quantity: 5, watt: 9, hoursPerDay: 6),
    Appliance(name: 'AC', quantity: 1, watt: 900, hoursPerDay: 8),
  ];
  double _tariffPerKWh = AppConstants.defaultTariffPerKWh;

  bool _loading = false;
  String? _error;
  EnergyPredictionResponse? _ai;
  Timer? _debounce;

  String get _apiKey {
    // Try to get from environment variables
    for (final envName in AppConstants.apiKeyEnvNames) {
      const key1 = String.fromEnvironment('GEMINI_API_KEY');
      const key2 = String.fromEnvironment('GOOGLE_GENAI_API_KEY');

      if (envName == 'GEMINI_API_KEY' && key1.isNotEmpty) return key1;
      if (envName == 'GOOGLE_GENAI_API_KEY' && key2.isNotEmpty) return key2;
    }

    // Fallback to local constant
    if (AppConstants.geminiApiKey.isNotEmpty) {
      return AppConstants.geminiApiKey;
    }

    return '';
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _getTips());
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  void _addItem() {
    setState(() {
      _items.add(
        Appliance(name: 'Perangkat', quantity: 1, watt: 60, hoursPerDay: 4),
      );
    });
    _scheduleAutoTips();
  }

  void _removeItem(int index) {
    setState(() {
      _items.removeAt(index);
    });
    _scheduleAutoTips();
  }

  void _scheduleAutoTips() {
    _debounce?.cancel();
    _debounce = Timer(
      const Duration(milliseconds: AppConstants.debounceDelayMs),
      _getTips,
    );
  }

  Future<void> _getTips() async {
    if (_apiKey.isEmpty) {
      setState(() {
        _error = 'GEMINI_API_KEY belum di-set.';
      });
      return;
    }

    setState(() {
      _loading = true;
      _error = null;
      _ai = null;
    });

    try {
      final service = GeminiService(apiKey: _apiKey);
      final resp = await service.getEnergyTips(
        appliances: _items,
        tariffPerKWh: _tariffPerKWh,
      );
      setState(() => _ai = resp);
    } catch (e) {
      setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  List<EnergyTip> _sortedTips(List<EnergyTip> tips) {
    int rank(String p) {
      switch (p.toLowerCase()) {
        case 'high':
          return 0;
        case 'medium':
          return 1;
        case 'low':
          return 2;
        default:
          return 1;
      }
    }

    final list = [...tips];
    list.sort((a, b) => rank(a.priority).compareTo(rank(b.priority)));
    return list;
  }

  @override
  Widget build(BuildContext context) {
    final energyMetrics = _calculateEnergyMetrics();

    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              'assets/Logo-Techno-Art-2025.png',
              height: 108,
              width: 108,
              fit: BoxFit.contain,
            ),
            const SizedBox(width: 12),
            Text(widget.title),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () => _showInfoDialog(context),
            tooltip: 'Informasi Aplikasi',
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(AppConstants.largePadding),
          children: [
            TariffCard(
              tariffPerKWh: _tariffPerKWh,
              onChanged: (value) {
                setState(() => _tariffPerKWh = value);
                _scheduleAutoTips();
              },
            ),
            const SizedBox(height: AppConstants.largePadding),

            const SectionHeader(
              title: 'Perangkat Elektronik',
              icon: Icons.devices,
              subtitle: 'Masukkan perangkat yang ingin dianalisis',
            ),
            const SizedBox(height: 12),

            ..._buildDeviceList(),
            _buildAddDeviceButton(),

            const SizedBox(height: AppConstants.largePadding),
            const Divider(height: 32),

            AnimatedSwitcher(
              duration: const Duration(milliseconds: 500),
              child: EfficiencySummary(
                key: ValueKey(_ai?.tips.length ?? 0),
                baselineMonthlyKWh: energyMetrics.monthly,
                baselineMonthlyCost: energyMetrics.cost,
                totalSavingsKWh: energyMetrics.totalSavingsKWh,
                totalSavingsCurrency: energyMetrics.totalSavingsCurrency,
                afterMonthlyKWh: energyMetrics.afterMonthlyKWh,
                afterMonthlyCost: energyMetrics.afterMonthlyCost,
                percentSaved: energyMetrics.pctSaved,
              ),
            ),

            const SizedBox(height: AppConstants.largePadding),

            ConsumptionCharts(
              dailyKWh: energyMetrics.daily,
              monthlyKWh: energyMetrics.monthly,
              items: _items,
              afterDailyKWh: _ai == null ? null : energyMetrics.afterDailyKWh,
              afterMonthlyKWh: _ai == null
                  ? null
                  : energyMetrics.afterMonthlyKWh,
            ),

            const SizedBox(height: 28),

            _buildRecommendationsSection(),
          ],
        ),
      ),
    );
  }

  EnergyMetrics _calculateEnergyMetrics() {
    final daily = EnergyCalculator.totalDailyKWh(_items);
    final monthly = EnergyCalculator.monthlyKWh(daily);
    final cost = EnergyCalculator.monthlyCost(monthly, _tariffPerKWh);

    final totalSavingsKWh =
        _ai?.tips.fold<double>(0, (s, t) => s + t.estimatedMonthlySavingsKWh) ??
        0.0;
    final providedSavingsCurrency =
        _ai?.tips.fold<double>(
          0,
          (s, t) => s + t.estimatedMonthlySavingsCurrency,
        ) ??
        0.0;

    final afterMonthlyKWh = (monthly - totalSavingsKWh).clamp(0.0, monthly);
    final afterDailyKWh = afterMonthlyKWh / 30.0;
    final afterMonthlyCost = EnergyCalculator.monthlyCost(
      afterMonthlyKWh,
      _tariffPerKWh,
    );

    final totalSavingsCurrency = providedSavingsCurrency > 0
        ? providedSavingsCurrency
        : EnergyCalculator.monthlyCost(totalSavingsKWh, _tariffPerKWh);

    final pctSaved = monthly > 0
        ? (totalSavingsKWh / monthly).clamp(0.0, 1.0)
        : 0.0;

    return EnergyMetrics(
      daily: daily,
      monthly: monthly,
      cost: cost,
      totalSavingsKWh: totalSavingsKWh,
      totalSavingsCurrency: totalSavingsCurrency,
      afterMonthlyKWh: afterMonthlyKWh,
      afterDailyKWh: afterDailyKWh,
      afterMonthlyCost: afterMonthlyCost,
      pctSaved: pctSaved,
    );
  }

  List<Widget> _buildDeviceList() {
    return _items.asMap().entries.map((entry) {
      final i = entry.key;
      final item = entry.value;
      return AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        margin: const EdgeInsets.only(bottom: 12),
        child: DeviceCard(
          appliance: item,
          index: i,
          onDelete: () => _removeItem(i),
          onChanged: _scheduleAutoTips,
        ),
      );
    }).toList();
  }

  Widget _buildAddDeviceButton() {
    return Container(
      margin: const EdgeInsets.only(top: 8),
      child: OutlinedButton.icon(
        onPressed: _addItem,
        icon: const Icon(Icons.add_circle_outline),
        label: const Text('Tambah Perangkat'),
        style: OutlinedButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        ),
      ),
    );
  }

  Widget _buildRecommendationsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(
          title: 'Rekomendasi AI',
          icon: Icons.lightbulb,
          subtitle: 'Tips hemat energi dari kecerdasan buatan',
        ),
        const SizedBox(height: 12),

        if (_apiKey.isEmpty) _buildApiKeyInfo(),
        if (_loading) _buildLoadingIndicator(),
        if (_error != null) _buildErrorIndicator(),
        if (_ai != null) _buildTipsList(),
      ],
    );
  }

  Widget _buildApiKeyInfo() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(
              Icons.info_outline,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                'Set API key di kLocalGeminiApiKey (main.dart) atau --dart-define untuk mendapatkan rekomendasi AI',
                style: TextStyle(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoadingIndicator() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: const [
            SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
            SizedBox(width: 12),
            Text('Menganalisis konsumsi energi...'),
          ],
        ),
      ),
    );
  }

  Widget _buildErrorIndicator() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            const Icon(Icons.error_outline, color: Colors.red),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                'Error: $_error',
                style: const TextStyle(color: Colors.red),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTipsList() {
    return AnimatedList(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      initialItemCount: _sortedTips(_ai!.tips).length,
      itemBuilder: (context, index, animation) {
        final tip = _sortedTips(_ai!.tips)[index];
        return SlideTransition(
          position: animation.drive(
            Tween(
              begin: const Offset(1, 0),
              end: Offset.zero,
            ).chain(CurveTween(curve: Curves.easeOut)),
          ),
          child: TipCard(tip: tip),
        );
      },
    );
  }

  void _showInfoDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.info_outline),
            SizedBox(width: 8),
            Text('Tentang Aplikasi'),
          ],
        ),
        content: Text(
          '${AppConstants.appDescription}\n\n'
          'Fitur:\n'
          '• Hitung konsumsi listrik harian & bulanan\n'
          '• Analisis efisiensi energi\n'
          '• Rekomendasi AI dengan prioritas\n'
          '• Visualisasi data dengan grafik\n\n'
          'Powered by Gemini AI 1.5 Flash\n'
          'TechnoArt 2025',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Tutup'),
          ),
        ],
      ),
    );
  }
}

class EnergyMetrics {
  final double daily;
  final double monthly;
  final double cost;
  final double totalSavingsKWh;
  final double totalSavingsCurrency;
  final double afterMonthlyKWh;
  final double afterDailyKWh;
  final double afterMonthlyCost;
  final double pctSaved;

  EnergyMetrics({
    required this.daily,
    required this.monthly,
    required this.cost,
    required this.totalSavingsKWh,
    required this.totalSavingsCurrency,
    required this.afterMonthlyKWh,
    required this.afterDailyKWh,
    required this.afterMonthlyCost,
    required this.pctSaved,
  });
}
