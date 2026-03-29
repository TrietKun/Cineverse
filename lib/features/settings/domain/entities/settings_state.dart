import 'package:flutter/material.dart';

/// Immutable state object holding every user-configurable setting in CineVerse.
///
/// Serialisable to/from JSON (plain `Map<String, dynamic>`) for Hive
/// persistence without code-gen dependencies.
class SettingsState {
  final ThemeMode themeMode;
  final String accentColor;
  final bool animationsEnabled;
  final bool glassEffectEnabled;
  final double fontSize;
  final bool highContrast;
  final bool reduceMotion;
  final String videoQuality;
  final bool wifiOnlyVideo;
  final bool autoPlayTrailer;
  final bool muteByDefault;
  final bool notifyNewRelease;
  final bool notifyUpcoming;
  final bool notifyWeeklyRec;
  final bool notifyTrending;
  final bool notifyWatchlist;
  final int notifStartHour;
  final int notifEndHour;
  final bool biometricEnabled;
  final bool autoSyncTmdb;
  final String appLanguage;
  final String contentRegion;
  final String subtitleLanguage;

  const SettingsState({
    this.themeMode = ThemeMode.system,
    this.accentColor = 'gold',
    this.animationsEnabled = true,
    this.glassEffectEnabled = true,
    this.fontSize = 14.0,
    this.highContrast = false,
    this.reduceMotion = false,
    this.videoQuality = 'Auto',
    this.wifiOnlyVideo = true,
    this.autoPlayTrailer = true,
    this.muteByDefault = false,
    this.notifyNewRelease = true,
    this.notifyUpcoming = true,
    this.notifyWeeklyRec = true,
    this.notifyTrending = false,
    this.notifyWatchlist = true,
    this.notifStartHour = 8,
    this.notifEndHour = 22,
    this.biometricEnabled = false,
    this.autoSyncTmdb = true,
    this.appLanguage = 'en',
    this.contentRegion = 'US',
    this.subtitleLanguage = 'en',
  });

  SettingsState copyWith({
    ThemeMode? themeMode,
    String? accentColor,
    bool? animationsEnabled,
    bool? glassEffectEnabled,
    double? fontSize,
    bool? highContrast,
    bool? reduceMotion,
    String? videoQuality,
    bool? wifiOnlyVideo,
    bool? autoPlayTrailer,
    bool? muteByDefault,
    bool? notifyNewRelease,
    bool? notifyUpcoming,
    bool? notifyWeeklyRec,
    bool? notifyTrending,
    bool? notifyWatchlist,
    int? notifStartHour,
    int? notifEndHour,
    bool? biometricEnabled,
    bool? autoSyncTmdb,
    String? appLanguage,
    String? contentRegion,
    String? subtitleLanguage,
  }) {
    return SettingsState(
      themeMode: themeMode ?? this.themeMode,
      accentColor: accentColor ?? this.accentColor,
      animationsEnabled: animationsEnabled ?? this.animationsEnabled,
      glassEffectEnabled: glassEffectEnabled ?? this.glassEffectEnabled,
      fontSize: fontSize ?? this.fontSize,
      highContrast: highContrast ?? this.highContrast,
      reduceMotion: reduceMotion ?? this.reduceMotion,
      videoQuality: videoQuality ?? this.videoQuality,
      wifiOnlyVideo: wifiOnlyVideo ?? this.wifiOnlyVideo,
      autoPlayTrailer: autoPlayTrailer ?? this.autoPlayTrailer,
      muteByDefault: muteByDefault ?? this.muteByDefault,
      notifyNewRelease: notifyNewRelease ?? this.notifyNewRelease,
      notifyUpcoming: notifyUpcoming ?? this.notifyUpcoming,
      notifyWeeklyRec: notifyWeeklyRec ?? this.notifyWeeklyRec,
      notifyTrending: notifyTrending ?? this.notifyTrending,
      notifyWatchlist: notifyWatchlist ?? this.notifyWatchlist,
      notifStartHour: notifStartHour ?? this.notifStartHour,
      notifEndHour: notifEndHour ?? this.notifEndHour,
      biometricEnabled: biometricEnabled ?? this.biometricEnabled,
      autoSyncTmdb: autoSyncTmdb ?? this.autoSyncTmdb,
      appLanguage: appLanguage ?? this.appLanguage,
      contentRegion: contentRegion ?? this.contentRegion,
      subtitleLanguage: subtitleLanguage ?? this.subtitleLanguage,
    );
  }

  // ---------------------------------------------------------------------------
  // Serialisation helpers (Hive stores individual keys, but these are useful
  // for import / export and testing.)
  // ---------------------------------------------------------------------------

  static const _themeModeMap = {
    'light': ThemeMode.light,
    'dark': ThemeMode.dark,
    'system': ThemeMode.system,
  };

  Map<String, dynamic> toJson() {
    return {
      'themeMode': _themeModeMap.entries
          .firstWhere((e) => e.value == themeMode,
              orElse: () => const MapEntry('system', ThemeMode.system))
          .key,
      'accentColor': accentColor,
      'animationsEnabled': animationsEnabled,
      'glassEffectEnabled': glassEffectEnabled,
      'fontSize': fontSize,
      'highContrast': highContrast,
      'reduceMotion': reduceMotion,
      'videoQuality': videoQuality,
      'wifiOnlyVideo': wifiOnlyVideo,
      'autoPlayTrailer': autoPlayTrailer,
      'muteByDefault': muteByDefault,
      'notifyNewRelease': notifyNewRelease,
      'notifyUpcoming': notifyUpcoming,
      'notifyWeeklyRec': notifyWeeklyRec,
      'notifyTrending': notifyTrending,
      'notifyWatchlist': notifyWatchlist,
      'notifStartHour': notifStartHour,
      'notifEndHour': notifEndHour,
      'biometricEnabled': biometricEnabled,
      'autoSyncTmdb': autoSyncTmdb,
      'appLanguage': appLanguage,
      'contentRegion': contentRegion,
      'subtitleLanguage': subtitleLanguage,
    };
  }

  factory SettingsState.fromJson(Map<String, dynamic> json) {
    return SettingsState(
      themeMode:
          _themeModeMap[json['themeMode'] as String?] ?? ThemeMode.system,
      accentColor: json['accentColor'] as String? ?? 'gold',
      animationsEnabled: json['animationsEnabled'] as bool? ?? true,
      glassEffectEnabled: json['glassEffectEnabled'] as bool? ?? true,
      fontSize: (json['fontSize'] as num?)?.toDouble() ?? 14.0,
      highContrast: json['highContrast'] as bool? ?? false,
      reduceMotion: json['reduceMotion'] as bool? ?? false,
      videoQuality: json['videoQuality'] as String? ?? 'Auto',
      wifiOnlyVideo: json['wifiOnlyVideo'] as bool? ?? true,
      autoPlayTrailer: json['autoPlayTrailer'] as bool? ?? true,
      muteByDefault: json['muteByDefault'] as bool? ?? false,
      notifyNewRelease: json['notifyNewRelease'] as bool? ?? true,
      notifyUpcoming: json['notifyUpcoming'] as bool? ?? true,
      notifyWeeklyRec: json['notifyWeeklyRec'] as bool? ?? true,
      notifyTrending: json['notifyTrending'] as bool? ?? false,
      notifyWatchlist: json['notifyWatchlist'] as bool? ?? true,
      notifStartHour: json['notifStartHour'] as int? ?? 8,
      notifEndHour: json['notifEndHour'] as int? ?? 22,
      biometricEnabled: json['biometricEnabled'] as bool? ?? false,
      autoSyncTmdb: json['autoSyncTmdb'] as bool? ?? true,
      appLanguage: json['appLanguage'] as String? ?? 'en',
      contentRegion: json['contentRegion'] as String? ?? 'US',
      subtitleLanguage: json['subtitleLanguage'] as String? ?? 'en',
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SettingsState &&
          runtimeType == other.runtimeType &&
          themeMode == other.themeMode &&
          accentColor == other.accentColor &&
          animationsEnabled == other.animationsEnabled &&
          glassEffectEnabled == other.glassEffectEnabled &&
          fontSize == other.fontSize &&
          highContrast == other.highContrast &&
          reduceMotion == other.reduceMotion &&
          videoQuality == other.videoQuality &&
          wifiOnlyVideo == other.wifiOnlyVideo &&
          autoPlayTrailer == other.autoPlayTrailer &&
          muteByDefault == other.muteByDefault &&
          notifyNewRelease == other.notifyNewRelease &&
          notifyUpcoming == other.notifyUpcoming &&
          notifyWeeklyRec == other.notifyWeeklyRec &&
          notifyTrending == other.notifyTrending &&
          notifyWatchlist == other.notifyWatchlist &&
          notifStartHour == other.notifStartHour &&
          notifEndHour == other.notifEndHour &&
          biometricEnabled == other.biometricEnabled &&
          autoSyncTmdb == other.autoSyncTmdb &&
          appLanguage == other.appLanguage &&
          contentRegion == other.contentRegion &&
          subtitleLanguage == other.subtitleLanguage;

  @override
  int get hashCode => Object.hashAll([
        themeMode,
        accentColor,
        animationsEnabled,
        glassEffectEnabled,
        fontSize,
        highContrast,
        reduceMotion,
        videoQuality,
        wifiOnlyVideo,
        autoPlayTrailer,
        muteByDefault,
        notifyNewRelease,
        notifyUpcoming,
        notifyWeeklyRec,
        notifyTrending,
        notifyWatchlist,
        notifStartHour,
        notifEndHour,
        biometricEnabled,
        autoSyncTmdb,
        appLanguage,
        contentRegion,
        subtitleLanguage,
      ]);
}
