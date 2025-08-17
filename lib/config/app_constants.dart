class AppConstants {
  // API Configuration
  static const String geminiApiKey = 'AIzaSyDO3UFvxlycpeROQ5KS2nL8B655HKxdiJY';

  // App Information
  static const String appTitle = 'Hemat Listrik';
  static const String appDescription =
      'Aplikasi Hemat Listrik membantu Anda menganalisis konsumsi energi dan mendapatkan rekomendasi hemat listrik dari AI.';

  // Default Values
  static const double defaultTariffPerKWh = 1500.0;
  static const int debounceDelayMs = 700;

  // UI Constants
  static const double defaultPadding = 16.0;
  static const double largePadding = 24.0;
  static const double smallPadding = 8.0;
  static const double borderRadius = 16.0;
  static const double iconSize = 20.0;

  // Chart Colors
  static const List<String> chartColorHex = [
    '#2196F3', // Blue
    '#4CAF50', // Green
    '#FF9800', // Orange
    '#9C27B0', // Purple
    '#009688', // Teal
    '#F44336', // Red
    '#FFC107', // Amber
    '#3F51B5', // Indigo
  ];

  // Environment Variable Names
  static const List<String> apiKeyEnvNames = [
    'GEMINI_API_KEY',
    'GOOGLE_GENAI_API_KEY',
  ];

  // Device Presets
  static final Map<String, Map<String, dynamic>> devicePresets = {
    'Lampu LED': {'watt': 9.0, 'icon': 'lightbulb'},
    'AC 1PK': {'watt': 900.0, 'icon': 'ac_unit'},
    'TV LED 32"': {'watt': 65.0, 'icon': 'tv'},
    'Kulkas 2 Pintu': {'watt': 150.0, 'icon': 'kitchen'},
    'Kipas Angin': {'watt': 45.0, 'icon': 'toys'},
    'Komputer': {'watt': 300.0, 'icon': 'computer'},
    'Mesin Cuci': {'watt': 500.0, 'icon': 'local_laundry_service'},
  };
}
