import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';

import '../../core/constants/app_constants.dart';

// ---------------------------------------------------------------------------
// Theme Provider
// ---------------------------------------------------------------------------

/// Manages the application [ThemeMode] and persists it in Hive.
class ThemeModeNotifier extends StateNotifier<ThemeMode> {
  ThemeModeNotifier() : super(ThemeMode.system) {
    _loadFromStorage();
  }

  static const _validModes = {
    'light': ThemeMode.light,
    'dark': ThemeMode.dark,
    'system': ThemeMode.system,
  };

  void _loadFromStorage() {
    final box = Hive.box(AppConstants.settingsBox);
    final stored = box.get(AppConstants.themeModeSetting) as String?;
    if (stored != null && _validModes.containsKey(stored)) {
      state = _validModes[stored]!;
    }
  }

  /// Updates the theme mode and persists the choice.
  Future<void> setThemeMode(ThemeMode mode) async {
    state = mode;
    final box = Hive.box(AppConstants.settingsBox);
    final key = _validModes.entries
        .firstWhere((e) => e.value == mode)
        .key;
    await box.put(AppConstants.themeModeSetting, key);
  }

  /// Cycles through system -> light -> dark -> system.
  Future<void> toggleThemeMode() async {
    switch (state) {
      case ThemeMode.system:
        await setThemeMode(ThemeMode.light);
      case ThemeMode.light:
        await setThemeMode(ThemeMode.dark);
      case ThemeMode.dark:
        await setThemeMode(ThemeMode.system);
    }
  }
}

/// Provider for the current [ThemeMode].
final themeModeProvider =
    StateNotifierProvider<ThemeModeNotifier, ThemeMode>((ref) {
  return ThemeModeNotifier();
});

/// Convenience provider that returns `true` when the effective theme is dark.
final isDarkModeProvider = Provider<bool>((ref) {
  final mode = ref.watch(themeModeProvider);
  if (mode == ThemeMode.system) {
    final brightness =
        PlatformDispatcher.instance.platformBrightness;
    return brightness == Brightness.dark;
  }
  return mode == ThemeMode.dark;
});

// ---------------------------------------------------------------------------
// Locale Provider
// ---------------------------------------------------------------------------

/// Supported locales for the app.
enum AppLocale {
  english('en', 'English'),
  vietnamese('vi', 'Tieng Viet');

  const AppLocale(this.code, this.label);

  final String code;
  final String label;

  Locale toLocale() => Locale(code);
}

/// Manages the application [Locale] and persists it in Hive.
class LocaleNotifier extends StateNotifier<AppLocale> {
  LocaleNotifier() : super(AppLocale.english) {
    _loadFromStorage();
  }

  void _loadFromStorage() {
    final box = Hive.box(AppConstants.settingsBox);
    final stored = box.get(AppConstants.languageSetting) as String?;
    if (stored != null) {
      final match = AppLocale.values.where((l) => l.code == stored);
      if (match.isNotEmpty) {
        state = match.first;
      }
    }
  }

  /// Updates the locale and persists the choice.
  Future<void> setLocale(AppLocale locale) async {
    state = locale;
    final box = Hive.box(AppConstants.settingsBox);
    await box.put(AppConstants.languageSetting, locale.code);
  }
}

/// Provider for the current [AppLocale].
final localeProvider =
    StateNotifierProvider<LocaleNotifier, AppLocale>((ref) {
  return LocaleNotifier();
});
