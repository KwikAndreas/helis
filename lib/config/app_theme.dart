import 'package:flutter/material.dart';

class AppTheme {
  // Main brand color
  static const Color _seedColor = Color(0xFF34C759);

  // Background colors
  static const Color _lightScaffoldBg = Color(0xFFF8F9FA);
  static const Color _darkScaffoldBg = Color(0xFF121212);

  static ThemeData get lightTheme => _buildTheme(
    ColorScheme.fromSeed(seedColor: _seedColor, brightness: Brightness.light),
    _lightScaffoldBg,
  );

  static ThemeData get darkTheme => _buildTheme(
    ColorScheme.fromSeed(seedColor: _seedColor, brightness: Brightness.dark),
    _darkScaffoldBg,
  );

  static ThemeData _buildTheme(ColorScheme scheme, Color scaffoldBg) {
    return ThemeData(
      colorScheme: scheme,
      useMaterial3: true,
      scaffoldBackgroundColor: scaffoldBg,
      appBarTheme: AppBarTheme(
        centerTitle: true,
        backgroundColor: scheme.surface,
        foregroundColor: scheme.onSurface,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
      ),
      cardTheme: CardThemeData(
        elevation: 2,
        shadowColor: scheme.shadow.withOpacity(0.1),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        margin: const EdgeInsets.symmetric(vertical: 8),
        surfaceTintColor: scheme.surfaceTint.withOpacity(0.05),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: scheme.surface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: scheme.outline.withOpacity(0.5)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: scheme.outline.withOpacity(0.5)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: scheme.primary, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 12,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          side: BorderSide(color: scheme.primary),
        ),
      ),
      dividerTheme: DividerThemeData(
        color: scheme.outline.withOpacity(0.2),
        thickness: 1,
      ),
    );
  }
}
