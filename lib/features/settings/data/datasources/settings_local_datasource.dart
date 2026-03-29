import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

import 'package:cineverse/features/settings/domain/entities/settings_state.dart';

/// Hive-backed local persistence for user settings.
///
/// Each setting is stored as an individual key inside the Hive box so that
/// single-field updates are cheap and no serialisation adapter is required.
class SettingsLocalDatasource {
  final Box<dynamic> _box;

  SettingsLocalDatasource(this._box);

  // ---------------------------------------------------------------------------
  // Hive keys -- keep in sync with SettingsState fields
  // ---------------------------------------------------------------------------

  static const _kThemeMode = 'theme_mode';
  static const _kAccentColor = 'accent_color';
  static const _kAnimationsEnabled = 'animations_enabled';
  static const _kGlassEffectEnabled = 'glass_effect_enabled';
  static const _kFontSize = 'font_size';
  static const _kHighContrast = 'high_contrast';
  static const _kReduceMotion = 'reduce_motion';
  static const _kVideoQuality = 'video_quality';
  static const _kWifiOnlyVideo = 'wifi_only_video';
  static const _kAutoPlayTrailer = 'auto_play_trailer';
  static const _kMuteByDefault = 'mute_by_default';
  static const _kNotifyNewRelease = 'notify_new_release';
  static const _kNotifyUpcoming = 'notify_upcoming';
  static const _kNotifyWeeklyRec = 'notify_weekly_rec';
  static const _kNotifyTrending = 'notify_trending';
  static const _kNotifyWatchlist = 'notify_watchlist';
  static const _kNotifStartHour = 'notif_start_hour';
  static const _kNotifEndHour = 'notif_end_hour';
  static const _kBiometricEnabled = 'biometric_enabled';
  static const _kAutoSyncTmdb = 'auto_sync_tmdb';
  static const _kAppLanguage = 'app_language';
  static const _kContentRegion = 'content_region';
  static const _kSubtitleLanguage = 'subtitle_language';

  // ---------------------------------------------------------------------------
  // Theme mode helpers
  // ---------------------------------------------------------------------------

  static const _themeModeMap = {
    'light': ThemeMode.light,
    'dark': ThemeMode.dark,
    'system': ThemeMode.system,
  };

  static String _themeModeToString(ThemeMode mode) {
    return _themeModeMap.entries
        .firstWhere((e) => e.value == mode,
            orElse: () => const MapEntry('system', ThemeMode.system))
        .key;
  }

  static ThemeMode _stringToThemeMode(String? value) {
    return _themeModeMap[value] ?? ThemeMode.system;
  }

  // ---------------------------------------------------------------------------
  // Public API
  // ---------------------------------------------------------------------------

  /// Read a single key with a typed default.
  T getSetting<T>(String key, T defaultValue) {
    final value = _box.get(key);
    if (value is T) return value;
    return defaultValue;
  }

  /// Write a single key.
  Future<void> saveSetting(String key, dynamic value) async {
    await _box.put(key, value);
  }

  /// Load the complete [SettingsState] from individual Hive keys.
  SettingsState loadSettings() {
    return SettingsState(
      themeMode: _stringToThemeMode(
        getSetting<String?>(_kThemeMode, null),
      ),
      accentColor: getSetting<String>(_kAccentColor, 'gold'),
      animationsEnabled: getSetting<bool>(_kAnimationsEnabled, true),
      glassEffectEnabled: getSetting<bool>(_kGlassEffectEnabled, true),
      fontSize: getSetting<double>(_kFontSize, 14.0),
      highContrast: getSetting<bool>(_kHighContrast, false),
      reduceMotion: getSetting<bool>(_kReduceMotion, false),
      videoQuality: getSetting<String>(_kVideoQuality, 'Auto'),
      wifiOnlyVideo: getSetting<bool>(_kWifiOnlyVideo, true),
      autoPlayTrailer: getSetting<bool>(_kAutoPlayTrailer, true),
      muteByDefault: getSetting<bool>(_kMuteByDefault, false),
      notifyNewRelease: getSetting<bool>(_kNotifyNewRelease, true),
      notifyUpcoming: getSetting<bool>(_kNotifyUpcoming, true),
      notifyWeeklyRec: getSetting<bool>(_kNotifyWeeklyRec, true),
      notifyTrending: getSetting<bool>(_kNotifyTrending, false),
      notifyWatchlist: getSetting<bool>(_kNotifyWatchlist, true),
      notifStartHour: getSetting<int>(_kNotifStartHour, 8),
      notifEndHour: getSetting<int>(_kNotifEndHour, 22),
      biometricEnabled: getSetting<bool>(_kBiometricEnabled, false),
      autoSyncTmdb: getSetting<bool>(_kAutoSyncTmdb, true),
      appLanguage: getSetting<String>(_kAppLanguage, 'en'),
      contentRegion: getSetting<String>(_kContentRegion, 'US'),
      subtitleLanguage: getSetting<String>(_kSubtitleLanguage, 'en'),
    );
  }

  /// Persist every field of [settings] to individual Hive keys.
  Future<void> saveSettings(SettingsState settings) async {
    await _box.putAll({
      _kThemeMode: _themeModeToString(settings.themeMode),
      _kAccentColor: settings.accentColor,
      _kAnimationsEnabled: settings.animationsEnabled,
      _kGlassEffectEnabled: settings.glassEffectEnabled,
      _kFontSize: settings.fontSize,
      _kHighContrast: settings.highContrast,
      _kReduceMotion: settings.reduceMotion,
      _kVideoQuality: settings.videoQuality,
      _kWifiOnlyVideo: settings.wifiOnlyVideo,
      _kAutoPlayTrailer: settings.autoPlayTrailer,
      _kMuteByDefault: settings.muteByDefault,
      _kNotifyNewRelease: settings.notifyNewRelease,
      _kNotifyUpcoming: settings.notifyUpcoming,
      _kNotifyWeeklyRec: settings.notifyWeeklyRec,
      _kNotifyTrending: settings.notifyTrending,
      _kNotifyWatchlist: settings.notifyWatchlist,
      _kNotifStartHour: settings.notifStartHour,
      _kNotifEndHour: settings.notifEndHour,
      _kBiometricEnabled: settings.biometricEnabled,
      _kAutoSyncTmdb: settings.autoSyncTmdb,
      _kAppLanguage: settings.appLanguage,
      _kContentRegion: settings.contentRegion,
      _kSubtitleLanguage: settings.subtitleLanguage,
    });
  }
}
