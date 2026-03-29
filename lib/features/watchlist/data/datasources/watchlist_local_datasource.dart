import 'dart:convert';

import 'package:hive/hive.dart';

import 'package:cineverse/features/watchlist/data/models/watchlist_models.dart';

/// Local persistence layer for watchlist data using Hive.
class WatchlistLocalDatasource {
  final Box<dynamic> _box;

  WatchlistLocalDatasource(this._box);

  Future<void> addItem(WatchlistItemModel item) async {
    final jsonString = jsonEncode(item.toJson());
    await _box.put(item.slug, jsonString);
  }

  Future<void> removeItem(String slug) async {
    await _box.delete(slug);
  }

  List<WatchlistItemModel> getAll() {
    final items = <WatchlistItemModel>[];

    for (final key in _box.keys) {
      final jsonString = _box.get(key) as String?;
      if (jsonString == null) continue;

      try {
        final jsonMap = jsonDecode(jsonString) as Map<String, dynamic>;
        items.add(WatchlistItemModel.fromJson(jsonMap));
      } catch (_) {
        // Skip corrupted entries.
      }
    }

    items.sort((a, b) {
      final aDate = a.addedAt ?? DateTime(1970);
      final bDate = b.addedAt ?? DateTime(1970);
      return bDate.compareTo(aDate);
    });

    return items;
  }

  bool isInWatchlist(String slug) {
    return _box.containsKey(slug);
  }

  Future<void> clear() async {
    await _box.clear();
  }
}
