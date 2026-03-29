import 'package:cineverse/features/settings/domain/entities/settings_state.dart';

/// Contract for settings persistence.
abstract class SettingsRepository {
  /// Load all settings from storage.
  SettingsState loadSettings();

  /// Persist the complete settings state.
  Future<void> saveSettings(SettingsState settings);

  /// Persist a single setting by [key].
  Future<void> saveSetting(String key, dynamic value);

  /// Read a single setting by [key], returning [defaultValue] if absent.
  T getSetting<T>(String key, T defaultValue);
}
