import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Nyimpen preferensi tema (Terang/Gelap/Sistem) user, persist ke
/// shared_preferences, dan langsung apply ke seluruh app lewat
/// Get.changeThemeMode().
class ThemeService extends GetxService {
  static ThemeService get to => Get.find();

  static const _prefsKey = 'app_theme_mode';

  final Rx<ThemeMode> themeMode = ThemeMode.light.obs;

  Future<ThemeService> init() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(_prefsKey);
    themeMode.value = _fromString(saved) ?? ThemeMode.light;
    return this;
  }

  String get label {
    switch (themeMode.value) {
      case ThemeMode.light:
        return 'Terang';
      case ThemeMode.dark:
        return 'Gelap';
      case ThemeMode.system:
        return 'Ikuti Sistem';
    }
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    themeMode.value = mode;
    Get.changeThemeMode(mode);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_prefsKey, _toString(mode));
  }

  String _toString(ThemeMode mode) => mode.name;

  ThemeMode? _fromString(String? value) {
    switch (value) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      case 'system':
        return ThemeMode.system;
      default:
        return null;
    }
  }
}
