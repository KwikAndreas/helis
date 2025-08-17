import 'dart:convert';
import 'package:google_generative_ai/google_generative_ai.dart';
import '../models/appliance.dart';
import '../models/prediction.dart';
import 'calculator.dart';

class GeminiService {
  final String apiKey;
  final String model;

  GeminiService({required this.apiKey, this.model = 'gemini-1.5-flash'});

  GenerativeModel _client() => GenerativeModel(model: model, apiKey: apiKey);

  Future<EnergyPredictionResponse> getEnergyTips({
    required List<Appliance> appliances,
    required double tariffPerKWh,
    String locale = 'id_ID',
  }) async {
    final dailyKWh = EnergyCalculator.totalDailyKWh(appliances);
    final monthlyKWh = EnergyCalculator.monthlyKWh(dailyKWh);
    final monthlyCost = EnergyCalculator.monthlyCost(monthlyKWh, tariffPerKWh);

    try {
      final prompt = _buildPrompt(
        appliances: appliances,
        tariffPerKWh: tariffPerKWh,
        locale: locale,
        dailyKWh: dailyKWh,
        monthlyKWh: monthlyKWh,
        monthlyCost: monthlyCost,
      );

      final model = _client();
      final resp = await model.generateContent([
        Content.text(prompt),
        Content.text(
          'Return ONLY valid minified JSON matching this schema: {"dailyKWh": number, "monthlyKWh": number, "monthlyCost": number, "tips": [{"title": string, "description": string, "estimatedMonthlySavingsKWh": number, "estimatedMonthlySavingsCurrency": number, "priority": "High"|"Medium"|"Low"}]}',
        ),
      ]);

      final text = resp.text ?? '';
      try {
        final Map<String, dynamic> json = jsonDecode(_sanitizeAiText(text));
        return EnergyPredictionResponse.fromJson(json);
      } catch (_) {
        return _getFallbackResponse(dailyKWh, monthlyKWh, monthlyCost);
      }
    } catch (e) {
      // Handle network or API errors
      print('Error connecting to AI service: $e');
      return _getFallbackResponse(dailyKWh, monthlyKWh, monthlyCost);
    }
  }

  EnergyPredictionResponse _getFallbackResponse(
    double dailyKWh,
    double monthlyKWh,
    double monthlyCost,
  ) {
    return EnergyPredictionResponse(
      dailyKWh: dailyKWh,
      monthlyKWh: monthlyKWh,
      monthlyCost: monthlyCost,
      tips: [
        EnergyTip(
          title: 'Gunakan Peralatan Secara Efisien',
          description:
              'Matikan peralatan yang tidak digunakan dan atur suhu AC ke 26-27°C untuk menghemat energi.',
          estimatedMonthlySavingsKWh: monthlyKWh * 0.1,
          estimatedMonthlySavingsCurrency: monthlyCost * 0.1,
          priority: 'High',
        ),
        EnergyTip(
          title: 'Manfaatkan Cahaya Alami',
          description:
              'Buka tirai dan jendela di siang hari untuk mengurangi penggunaan lampu.',
          estimatedMonthlySavingsKWh: monthlyKWh * 0.05,
          estimatedMonthlySavingsCurrency: monthlyCost * 0.05,
          priority: 'Medium',
        ),
      ],
    );
  }

  String _sanitizeAiText(String input) {
    var s = input.trim();
    s = s.replaceAll('```json', '').replaceAll('```', '');
    final start = s.indexOf('{');
    final end = s.lastIndexOf('}');
    if (start != -1 && end != -1 && end > start) {
      s = s.substring(start, end + 1);
    }
    return s;
  }

  String _buildPrompt({
    required List<Appliance> appliances,
    required double tariffPerKWh,
    required String locale,
    required double dailyKWh,
    required double monthlyKWh,
    required double monthlyCost,
  }) {
    final currency = EnergyCalculator.formatCurrency(
      tariffPerKWh,
      locale: locale,
    );
    final items = appliances.map((e) => e.toJson()).toList();

    return '''
Kamu adalah asisten efisiensi energi untuk rumah tangga di Indonesia. Pengguna mengisi daftar peralatan listrik, jumlah, daya (Watt per unit), dan lama pemakaian per hari (jam).

Data pengguna:
- Tariff per kWh: ~ $currency per kWh (angka asli: $tariffPerKWh)
- Rangkuman kalkulasi dasar: dailyKWh=$dailyKWh, monthlyKWh=$monthlyKWh, monthlyCost=$monthlyCost
- Items (JSON): ${jsonEncode(items)}

Tugas:
1) Validasi asumsi sederhana dan jika pemakaian terlihat tidak wajar, sebutkan dalam tips.
2) Berikan 3-6 rekomendasi hemat energi yang spesifik berdasarkan pola pemakaian. Contoh: Jika ada AC siang hari, sarankan kombinasi kipas siang + AC malam, atur suhu 26-27°C, bersihkan filter, tutup celah pintu/jendela.
3) Beri PRIORITAS untuk tiap tips (High/Medium/Low) berdasarkan dampak penghematan dan kemudahan penerapan. Taruh di field "priority".
4) Estimasikan penghematan per rekomendasi dalam kWh/bulan dan rupiah/bulan. Gunakan pendekatan konservatif-nyata, bukan angka besar mengada-ada.
5) Hasilkan output STRUKTUR JSON saja sesuai schema.
''';
  }
}
