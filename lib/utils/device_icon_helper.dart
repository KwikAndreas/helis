import 'package:flutter/material.dart';
import '../config/app_constants.dart';

class DeviceIconHelper {
  static IconData getDeviceIcon(String deviceName) {
    final name = deviceName.toLowerCase();

    // Check presets first
    for (final preset in AppConstants.devicePresets.entries) {
      if (name.contains(preset.key.toLowerCase())) {
        return _getIconFromString(preset.value['icon'] as String);
      }
    }

    // Fallback to keyword matching
    if (name.contains('ac') || name.contains('air')) return Icons.ac_unit;
    if (name.contains('lampu') || name.contains('lamp'))
      return Icons.lightbulb_outline;
    if (name.contains('tv') || name.contains('televisi')) return Icons.tv;
    if (name.contains('kulkas') || name.contains('fridge'))
      return Icons.kitchen;
    if (name.contains('kipas') || name.contains('fan')) return Icons.toys;
    if (name.contains('komputer') || name.contains('pc')) return Icons.computer;
    if (name.contains('mesin cuci') || name.contains('washing'))
      return Icons.local_laundry_service;

    return Icons.electrical_services;
  }

  static IconData _getIconFromString(String iconName) {
    switch (iconName) {
      case 'lightbulb':
        return Icons.lightbulb_outline;
      case 'ac_unit':
        return Icons.ac_unit;
      case 'tv':
        return Icons.tv;
      case 'kitchen':
        return Icons.kitchen;
      case 'toys':
        return Icons.toys;
      case 'computer':
        return Icons.computer;
      case 'local_laundry_service':
        return Icons.local_laundry_service;
      default:
        return Icons.electrical_services;
    }
  }
}
