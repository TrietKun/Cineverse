import 'package:cineverse/features/settings/data/datasources/settings_local_datasource.dart';
import 'package:cineverse/features/settings/domain/entities/settings_state.dart';
import 'package:cineverse/features/settings/domain/repositories/settings_repository.dart';

/// Concrete [SettingsRepository] backed by [SettingsLocalDatasource].
class SettingsRepositoryImpl implements SettingsRepository {
  final SettingsLocalDatasource _localDatasource;

  SettingsRepositoryImpl(this._localDatasource);

  @override
  SettingsState loadSettings() => _localDatasource.loadSettings();

  @override
  Future<void> saveSettings(SettingsState settings) =>
      _localDatasource.saveSettings(settings);

  @override
  Future<void> saveSetting(String key, dynamic value) =>
      _localDatasource.saveSetting(key, value);

  @override
  T getSetting<T>(String key, T defaultValue) =>
      _localDatasource.getSetting<T>(key, defaultValue);
}
