import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';

import 'config/app_theme.dart';
import 'config/app_constants.dart';
import 'pages/energy_home_page.dart';

void main() {
  // runApp(DevicePreview(enabled: true, builder: (context) => const MyApp()));
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.appTitle,
      themeMode: ThemeMode.system,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      debugShowCheckedModeBanner: false,
      home: const EnergyHomePage(title: AppConstants.appTitle),
    );
  }
}
