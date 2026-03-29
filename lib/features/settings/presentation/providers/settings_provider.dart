import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';

import 'package:cineverse/core/constants/app_constants.dart';
import 'package:cineverse/core/theme/app_colors.dart';
import 'package:cineverse/features/auth/presentation/providers/auth_provider.dart';
import 'package:cineverse/features/settings/data/datasources/settings_local_datasource.dart';
import 'package:cineverse/features/settings/data/repositories/settings_repository_impl.dart';
import 'package:cineverse/features/settings/domain/entities/settings_state.dart';
import 'package:cineverse/features/settings/domain/repositories/settings_repository.dart';
import 'package:cineverse/shared/providers/theme_provider.dart';

// ---------------------------------------------------------------------------
// Infrastructure providers
// ---------------------------------------------------------------------------

final _settingsBoxProvider = Provider<Box<dynamic>>((ref) {
  return Hive.box(AppConstants.settingsBox);
});

final settingsLocalDatasourceProvider =
    Provider<SettingsLocalDatasource>((ref) {
  return SettingsLocalDatasource(ref.watch(_settingsBoxProvider));
});

final settingsRepositoryProvider = Provider<SettingsRepository>((ref) {
  return SettingsRepositoryImpl(ref.watch(settingsLocalDatasourceProvider));
});

// ---------------------------------------------------------------------------
// Settings Notifier
// ---------------------------------------------------------------------------

/// Manages the full [SettingsState] and persists every mutation to Hive
/// immediately. Also keeps the shared [themeModeProvider] and
/// [localeProvider] in sync so the rest of the app rebuilds correctly.
class SettingsNotifier extends StateNotifier<SettingsState> {
  final Ref _ref;
  final SettingsRepository _repository;

  SettingsNotifier(this._ref, this._repository)
      : super(const SettingsState()) {
    _init();
  }

  void _init() {
    state = _repository.loadSettings();

    // Sync shared providers to match persisted settings on startup.
    _syncThemeMode(state.themeMode);
    _syncLocale(state.appLanguage);
  }

  // ---------------------------------------------------------------------------
  // Appearance
  // ---------------------------------------------------------------------------

  Future<void> setThemeMode(ThemeMode mode) async {
    state = state.copyWith(themeMode: mode);
    await _repository.saveSettings(state);
    _syncThemeMode(mode);
  }

  Future<void> setAccentColor(String color) async {
    state = state.copyWith(accentColor: color);
    await _repository.saveSettings(state);
  }

  Future<void> setFontSize(double size) async {
    final clamped = size.clamp(11.0, 19.0);
    state = state.copyWith(fontSize: clamped);
    await _repository.saveSettings(state);
  }

  Future<void> toggleAnimations() async {
    state = state.copyWith(animationsEnabled: !state.animationsEnabled);
    await _repository.saveSettings(state);
  }

  Future<void> toggleGlassEffect() async {
    state = state.copyWith(glassEffectEnabled: !state.glassEffectEnabled);
    await _repository.saveSettings(state);
  }

  Future<void> toggleHighContrast() async {
    state = state.copyWith(highContrast: !state.highContrast);
    await _repository.saveSettings(state);
  }

  Future<void> toggleReduceMotion() async {
    state = state.copyWith(reduceMotion: !state.reduceMotion);
    await _repository.saveSettings(state);
  }

  // ---------------------------------------------------------------------------
  // Video & Playback
  // ---------------------------------------------------------------------------

  Future<void> setVideoQuality(String quality) async {
    state = state.copyWith(videoQuality: quality);
    await _repository.saveSettings(state);
  }

  Future<void> toggleWifiOnlyVideo() async {
    state = state.copyWith(wifiOnlyVideo: !state.wifiOnlyVideo);
    await _repository.saveSettings(state);
  }

  Future<void> toggleAutoPlayTrailer() async {
    state = state.copyWith(autoPlayTrailer: !state.autoPlayTrailer);
    await _repository.saveSettings(state);
  }

  Future<void> toggleMuteByDefault() async {
    state = state.copyWith(muteByDefault: !state.muteByDefault);
    await _repository.saveSettings(state);
  }

  // ---------------------------------------------------------------------------
  // Notifications
  // ---------------------------------------------------------------------------

  Future<void> toggleNotifyNewRelease() async {
    state = state.copyWith(notifyNewRelease: !state.notifyNewRelease);
    await _repository.saveSettings(state);
  }

  Future<void> toggleNotifyUpcoming() async {
    state = state.copyWith(notifyUpcoming: !state.notifyUpcoming);
    await _repository.saveSettings(state);
  }

  Future<void> toggleNotifyWeeklyRec() async {
    state = state.copyWith(notifyWeeklyRec: !state.notifyWeeklyRec);
    await _repository.saveSettings(state);
  }

  Future<void> toggleNotifyTrending() async {
    state = state.copyWith(notifyTrending: !state.notifyTrending);
    await _repository.saveSettings(state);
  }

  Future<void> toggleNotifyWatchlist() async {
    state = state.copyWith(notifyWatchlist: !state.notifyWatchlist);
    await _repository.saveSettings(state);
  }

  Future<void> setNotifStartHour(int hour) async {
    state = state.copyWith(notifStartHour: hour.clamp(0, 23));
    await _repository.saveSettings(state);
  }

  Future<void> setNotifEndHour(int hour) async {
    state = state.copyWith(notifEndHour: hour.clamp(0, 23));
    await _repository.saveSettings(state);
  }

  // ---------------------------------------------------------------------------
  // Security & Data
  // ---------------------------------------------------------------------------

  Future<void> toggleBiometric() async {
    state = state.copyWith(biometricEnabled: !state.biometricEnabled);
    await _repository.saveSettings(state);
  }

  Future<void> toggleAutoSyncTmdb() async {
    state = state.copyWith(autoSyncTmdb: !state.autoSyncTmdb);
    await _repository.saveSettings(state);
  }

  // ---------------------------------------------------------------------------
  // Language & Region
  // ---------------------------------------------------------------------------

  Future<void> setAppLanguage(String language) async {
    state = state.copyWith(appLanguage: language);
    await _repository.saveSettings(state);
    _syncLocale(language);
  }

  Future<void> setContentRegion(String region) async {
    state = state.copyWith(contentRegion: region);
    await _repository.saveSettings(state);
  }

  Future<void> setSubtitleLanguage(String language) async {
    state = state.copyWith(subtitleLanguage: language);
    await _repository.saveSettings(state);
  }

  // ---------------------------------------------------------------------------
  // Auth delegation (convenience)
  // ---------------------------------------------------------------------------

  Future<void> logout() async {
    await _ref.read(authProvider.notifier).logout();
  }

  // ---------------------------------------------------------------------------
  // Reset
  // ---------------------------------------------------------------------------

  Future<void> resetToDefaults() async {
    state = const SettingsState();
    await _repository.saveSettings(state);
    _syncThemeMode(state.themeMode);
    _syncLocale(state.appLanguage);
  }

  // ---------------------------------------------------------------------------
  // Shared provider sync
  // ---------------------------------------------------------------------------

  void _syncThemeMode(ThemeMode mode) {
    final currentMode = _ref.read(themeModeProvider);
    if (currentMode != mode) {
      _ref.read(themeModeProvider.notifier).setThemeMode(mode);
    }
  }

  void _syncLocale(String languageCode) {
    final target = languageCode == 'vi' ? AppLocale.vietnamese : AppLocale.english;
    final current = _ref.read(localeProvider);
    if (current != target) {
      _ref.read(localeProvider.notifier).setLocale(target);
    }
  }
}

// ---------------------------------------------------------------------------
// Public Provider
// ---------------------------------------------------------------------------

/// The main settings state provider used by the settings UI.
final settingsProvider =
    StateNotifierProvider<SettingsNotifier, SettingsState>((ref) {
  final repository = ref.watch(settingsRepositoryProvider);
  return SettingsNotifier(ref, repository);
});

// ---------------------------------------------------------------------------
// Convenience Selectors
// ---------------------------------------------------------------------------

/// Whether animations are enabled globally.
final animationsEnabledProvider = Provider<bool>((ref) {
  return ref.watch(settingsProvider.select((s) => s.animationsEnabled));
});

/// Whether glass / blur effects are enabled.
final glassEffectEnabledProvider = Provider<bool>((ref) {
  return ref.watch(settingsProvider.select((s) => s.glassEffectEnabled));
});

/// Whether reduce-motion accessibility mode is on.
final reduceMotionProvider = Provider<bool>((ref) {
  return ref.watch(settingsProvider.select((s) => s.reduceMotion));
});

/// Current base font size (11-19).
final fontSizeProvider = Provider<double>((ref) {
  return ref.watch(settingsProvider.select((s) => s.fontSize));
});

/// Whether high-contrast mode is enabled.
final highContrastProvider = Provider<bool>((ref) {
  return ref.watch(settingsProvider.select((s) => s.highContrast));
});

/// Current video quality preference string.
final videoQualityProvider = Provider<String>((ref) {
  return ref.watch(settingsProvider.select((s) => s.videoQuality));
});

/// Resolves the accent color name to a [Color].
final accentColorProvider = Provider<Color>((ref) {
  final name = ref.watch(settingsProvider.select((s) => s.accentColor));
  switch (name) {
    case 'red':
      return AppColors.crimson;
    case 'teal':
      return AppColors.teal;
    case 'gold':
    default:
      return AppColors.gold;
  }
});
