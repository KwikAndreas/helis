class Appliance {
  String name;
  int quantity;
  double watt;
  double hoursPerDay;

  Appliance({
    required this.name,
    required this.quantity,
    required this.watt,
    required this.hoursPerDay,
  });

  double get dailyKWh => (quantity * watt * hoursPerDay) / 1000.0;

  Map<String, dynamic> toJson() => {
    'name': name,
    'quantity': quantity,
    'watt': watt,
    'hoursPerDay': hoursPerDay,
    'dailyKWh': dailyKWh,
  };

  factory Appliance.fromJson(Map<String, dynamic> json) => Appliance(
    name: json['name'] as String,
    quantity: (json['quantity'] as num).toInt(),
    watt: (json['watt'] as num).toDouble(),
    hoursPerDay: (json['hoursPerDay'] as num).toDouble(),
  );
}
