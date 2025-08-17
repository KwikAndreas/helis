class EnergyTip {
  final String title;
  final String description;
  final double estimatedMonthlySavingsKWh;
  final double estimatedMonthlySavingsCurrency;
  final String priority; // High | Medium | Low

  EnergyTip({
    required this.title,
    required this.description,
    required this.estimatedMonthlySavingsKWh,
    required this.estimatedMonthlySavingsCurrency,
    this.priority = 'Medium',
  });

  factory EnergyTip.fromJson(Map<String, dynamic> json) => EnergyTip(
    title: json['title'] as String,
    description: json['description'] as String,
    estimatedMonthlySavingsKWh:
        (json['estimatedMonthlySavingsKWh'] as num?)?.toDouble() ?? 0,
    estimatedMonthlySavingsCurrency:
        (json['estimatedMonthlySavingsCurrency'] as num?)?.toDouble() ?? 0,
    priority: (json['priority'] as String?)?.trim() ?? 'Medium',
  );

  Map<String, dynamic> toJson() => {
    'title': title,
    'description': description,
    'estimatedMonthlySavingsKWh': estimatedMonthlySavingsKWh,
    'estimatedMonthlySavingsCurrency': estimatedMonthlySavingsCurrency,
    'priority': priority,
  };
}

class EnergyPredictionResponse {
  final double dailyKWh;
  final double monthlyKWh;
  final double monthlyCost;
  final List<EnergyTip> tips;

  EnergyPredictionResponse({
    required this.dailyKWh,
    required this.monthlyKWh,
    required this.monthlyCost,
    required this.tips,
  });

  factory EnergyPredictionResponse.fromJson(Map<String, dynamic> json) =>
      EnergyPredictionResponse(
        dailyKWh: (json['dailyKWh'] as num).toDouble(),
        monthlyKWh: (json['monthlyKWh'] as num).toDouble(),
        monthlyCost: (json['monthlyCost'] as num).toDouble(),
        tips:
            (json['tips'] as List<dynamic>?)
                ?.map((e) => EnergyTip.fromJson(e as Map<String, dynamic>))
                .toList() ??
            const [],
      );

  Map<String, dynamic> toJson() => {
    'dailyKWh': dailyKWh,
    'monthlyKWh': monthlyKWh,
    'monthlyCost': monthlyCost,
    'tips': tips.map((e) => e.toJson()).toList(),
  };
}
