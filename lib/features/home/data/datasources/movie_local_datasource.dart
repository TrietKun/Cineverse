import 'dart:convert';

import 'package:hive/hive.dart';

import '../../../../core/constants/app_constants.dart';
import '../models/movie_model.dart';

/// Local cache for movie data using Hive with time-to-live (TTL) support.
class MovieLocalDatasource {
  static const String _timestampSuffix = '_timestamp';

  Box get _box => Hive.box(AppConstants.cacheBox);

  // ---------------------------------------------------------------------------
  // Movie list cache
  // ---------------------------------------------------------------------------

  Future<void> cacheMovies(String key, OPhimListResponse data) async {
    // Store the raw items as JSON list + pagination + CDN URL
    final cacheData = {
      'items': data.items.map((e) => e.toJson()).toList(),
      'pagination': {
        'totalItems': data.pagination.totalItems,
        'totalItemsPerPage': data.pagination.totalItemsPerPage,
        'currentPage': data.pagination.currentPage,
        'totalPages': data.pagination.totalPages,
      },
      'cdnImageUrl': data.cdnImageUrl,
    };
    final jsonString = jsonEncode(cacheData);
    await _box.put(key, jsonString);
    await _box.put(
      '$key$_timestampSuffix',
      DateTime.now().millisecondsSinceEpoch,
    );
  }

  OPhimListResponse? getCachedMovies(String key) {
    final jsonString = _box.get(key) as String?;
    final timestamp = _box.get('$key$_timestampSuffix') as int?;

    if (jsonString == null || timestamp == null) return null;

    final cachedAt = DateTime.fromMillisecondsSinceEpoch(timestamp);
    final age = DateTime.now().difference(cachedAt);

    if (age > AppConstants.listCacheDuration) {
      _box.delete(key);
      _box.delete('$key$_timestampSuffix');
      return null;
    }

    final json = jsonDecode(jsonString) as Map<String, dynamic>;
    final itemsList = (json['items'] as List<dynamic>?) ?? [];
    final paginationJson =
        json['pagination'] as Map<String, dynamic>? ?? {};

    return OPhimListResponse(
      status: 'success',
      items: itemsList
          .map((e) => OPhimMovieItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      pagination: OPhimPagination.fromJson(paginationJson),
      cdnImageUrl: json['cdnImageUrl']?.toString(),
    );
  }

  // ---------------------------------------------------------------------------
  // Genre list cache
  // ---------------------------------------------------------------------------

  Future<void> cacheGenres(String key, OPhimCategoryListResponse data) async {
    final jsonString = jsonEncode(
      data.items.map((c) => c.toJson()).toList(),
    );
    await _box.put(key, jsonString);
    await _box.put(
      '$key$_timestampSuffix',
      DateTime.now().millisecondsSinceEpoch,
    );
  }

  OPhimCategoryListResponse? getCachedGenres(String key) {
    final jsonString = _box.get(key) as String?;
    final timestamp = _box.get('$key$_timestampSuffix') as int?;

    if (jsonString == null || timestamp == null) return null;

    final cachedAt = DateTime.fromMillisecondsSinceEpoch(timestamp);
    final age = DateTime.now().difference(cachedAt);

    if (age > AppConstants.configCacheDuration) {
      _box.delete(key);
      _box.delete('$key$_timestampSuffix');
      return null;
    }

    final list = jsonDecode(jsonString) as List<dynamic>;
    return OPhimCategoryListResponse(
      status: 'success',
      items: list
          .map((e) => OPhimCategory.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Future<void> clearAll() async {
    await _box.clear();
  }
}
