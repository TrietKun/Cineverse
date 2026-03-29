import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../constants/app_constants.dart';

/// Centralized Hive storage service that manages all local persistence
/// including watchlist, network cache with TTL, and user settings.
class HiveService {
  static late Box<dynamic> _watchlistBox;
  static late Box<dynamic> _cacheBox;
  static late Box<dynamic> _settingsBox;

  // ---------------------------------------------------------------------------
  // Initialization
  // ---------------------------------------------------------------------------

  /// Must be called once before `runApp` to set up Hive.
  static Future<void> init() async {
    await Hive.initFlutter();

    _watchlistBox = await Hive.openBox(AppConstants.watchlistBox);
    _cacheBox = await Hive.openBox(AppConstants.cacheBox);
    _settingsBox = await Hive.openBox(AppConstants.settingsBox);
  }

  // ---------------------------------------------------------------------------
  // Watchlist operations
  // ---------------------------------------------------------------------------

  /// Add a movie to the watchlist. [key] is typically the movie ID.
  Future<void> addToWatchlist(String key, Map<String, dynamic> value) async {
    await _watchlistBox.put(key, jsonEncode(value));
  }

  /// Remove a movie from the watchlist.
  Future<void> removeFromWatchlist(String key) async {
    await _watchlistBox.delete(key);
  }

  /// Returns the watchlist item for the given [key], or `null`.
  Map<String, dynamic>? getWatchlistItem(String key) {
    final raw = _watchlistBox.get(key);
    if (raw == null) return null;
    return jsonDecode(raw as String) as Map<String, dynamic>;
  }

  /// Returns all watchlist items as a list of JSON maps.
  List<Map<String, dynamic>> getAllWatchlistItems() {
    return _watchlistBox.values.map((raw) {
      return jsonDecode(raw as String) as Map<String, dynamic>;
    }).toList();
  }

  /// Whether the given movie is in the watchlist.
  bool isInWatchlist(String key) {
    return _watchlistBox.containsKey(key);
  }

  /// Remove every item from the watchlist.
  Future<void> clearWatchlist() async {
    await _watchlistBox.clear();
  }

  // ---------------------------------------------------------------------------
  // Cache operations (with TTL)
  // ---------------------------------------------------------------------------

  /// Store a value in the cache with an associated timestamp.
  Future<void> putCache(String key, dynamic value) async {
    final wrapper = {
      'data': value,
      'timestamp': DateTime.now().millisecondsSinceEpoch,
    };
    await _cacheBox.put(key, jsonEncode(wrapper));
  }

  /// Retrieve a cached value, returning `null` if absent or expired.
  ///
  /// [ttl] defaults to [AppConstants.listCacheDuration].
  dynamic getCache(String key, {Duration? ttl}) {
    final raw = _cacheBox.get(key);
    if (raw == null) return null;

    final wrapper = jsonDecode(raw as String) as Map<String, dynamic>;
    final timestamp = wrapper['timestamp'] as int;
    final cachedAt = DateTime.fromMillisecondsSinceEpoch(timestamp);
    final effectiveTtl = ttl ?? AppConstants.listCacheDuration;

    if (DateTime.now().difference(cachedAt) > effectiveTtl) {
      // Expired -- lazily delete and return null.
      _cacheBox.delete(key);
      return null;
    }

    return wrapper['data'];
  }

  /// Returns `true` if a non-expired cache entry exists for [key].
  bool isCacheValid(String key, {Duration? ttl}) {
    return getCache(key, ttl: ttl) != null;
  }

  /// Remove a single cache entry.
  Future<void> deleteCache(String key) async {
    await _cacheBox.delete(key);
  }

  /// Remove all cache entries.
  Future<void> clearCache() async {
    await _cacheBox.clear();
  }

  // ---------------------------------------------------------------------------
  // Settings operations
  // ---------------------------------------------------------------------------

  /// Persist a setting value.
  Future<void> putSetting(String key, dynamic value) async {
    await _settingsBox.put(key, value);
  }

  /// Read a setting value.
  T? getSetting<T>(String key) {
    return _settingsBox.get(key) as T?;
  }

  /// Remove a setting.
  Future<void> deleteSetting(String key) async {
    await _settingsBox.delete(key);
  }

  /// Remove all settings.
  Future<void> clearSettings() async {
    await _settingsBox.clear();
  }

  // ---------------------------------------------------------------------------
  // Theme helpers
  // ---------------------------------------------------------------------------

  /// Persist the selected [ThemeMode].
  Future<void> setThemeMode(ThemeMode mode) async {
    await putSetting(AppConstants.themeModeSetting, mode.index);
  }

  /// Retrieve the persisted [ThemeMode], defaulting to [ThemeMode.dark].
  ThemeMode getThemeMode() {
    final index = getSetting<int>(AppConstants.themeModeSetting);
    if (index == null) return ThemeMode.dark;
    return ThemeMode.values[index];
  }

  // ---------------------------------------------------------------------------
  // Language helpers
  // ---------------------------------------------------------------------------

  /// Persist the selected language code (e.g. `'en'`, `'vi'`).
  Future<void> setLanguage(String languageCode) async {
    await putSetting(AppConstants.languageSetting, languageCode);
  }

  /// Retrieve the persisted language code, defaulting to `'en'`.
  String getLanguage() {
    return getSetting<String>(AppConstants.languageSetting) ?? 'en';
  }

  // ---------------------------------------------------------------------------
  // Global
  // ---------------------------------------------------------------------------

  /// Wipe all boxes. Use with caution.
  Future<void> clearAll() async {
    await Future.wait([
      _watchlistBox.clear(),
      _cacheBox.clear(),
      _settingsBox.clear(),
    ]);
  }
}

// -----------------------------------------------------------------------------
// Riverpod provider
// -----------------------------------------------------------------------------

/// Singleton [HiveService] provider. Ensure [HiveService.init] is called
/// before the [ProviderScope] is created.
final hiveServiceProvider = Provider<HiveService>((ref) {
  return HiveService();
});
