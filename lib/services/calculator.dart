import 'package:intl/intl.dart';
import '../models/appliance.dart';

class EnergyCalculator {
  static double totalDailyKWh(List<Appliance> items) =>
      items.fold(0.0, (sum, e) => sum + e.dailyKWh);

  static double monthlyKWh(double dailyKWh, {int days = 30}) => dailyKWh * days;

  static double monthlyCost(double monthlyKWh, double tariffPerKWh) =>
      monthlyKWh * tariffPerKWh;

  static String formatCurrency(num value, {String locale = 'id_ID'}) {
    final fmt = NumberFormat.currency(
      locale: locale,
      symbol: 'Rp',
      decimalDigits: 0,
    );
    return fmt.format(value);
  }
}
