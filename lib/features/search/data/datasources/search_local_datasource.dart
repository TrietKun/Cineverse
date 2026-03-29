import 'package:hive/hive.dart';

/// Local data source for persisting recent search queries.
///
/// Uses a Hive box named `search_history` to store up to [_maxSearches]
/// recent search terms as plain strings.
class SearchLocalDataSource {
  static const String _boxName = 'search_history';
  static const String _searchesKey = 'recent_searches';
  static const int _maxSearches = 20;

  Box<dynamic>? _box;

  /// Opens the Hive box if not already open.
  Future<Box<dynamic>> _getBox() async {
    if (_box == null || !_box!.isOpen) {
      _box = await Hive.openBox(_boxName);
    }
    return _box!;
  }

  /// Returns the list of recent search queries, most recent first.
  Future<List<String>> getRecentSearches() async {
    final box = await _getBox();
    final List<dynamic> raw = box.get(_searchesKey, defaultValue: <dynamic>[]);
    return raw.cast<String>();
  }

  /// Saves a new search query at the top of the list.
  ///
  /// If the query already exists, it is moved to the top.
  /// The list is capped at [_maxSearches] entries.
  Future<void> saveSearch(String query) async {
    final trimmed = query.trim();
    if (trimmed.isEmpty) return;

    final box = await _getBox();
    final List<dynamic> raw = box.get(_searchesKey, defaultValue: <dynamic>[]);
    final searches = raw.cast<String>();

    // Remove duplicate if exists, then insert at front.
    searches.remove(trimmed);
    searches.insert(0, trimmed);

    // Cap the list at max entries.
    if (searches.length > _maxSearches) {
      searches.removeRange(_maxSearches, searches.length);
    }

    await box.put(_searchesKey, searches);
  }

  /// Removes a single search query from the history.
  Future<void> removeSearch(String query) async {
    final box = await _getBox();
    final List<dynamic> raw = box.get(_searchesKey, defaultValue: <dynamic>[]);
    final searches = raw.cast<String>();

    searches.remove(query.trim());
    await box.put(_searchesKey, searches);
  }

  /// Clears all recent searches.
  Future<void> clearHistory() async {
    final box = await _getBox();
    await box.put(_searchesKey, <String>[]);
  }
}
