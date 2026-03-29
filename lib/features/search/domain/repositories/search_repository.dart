import 'package:cineverse/features/home/domain/entities/movie_entity.dart';

/// Abstract contract for search data access.
abstract class SearchRepository {
  /// Searches movies by keyword with pagination.
  Future<MovieListResult> searchMovies({
    required String query,
    int page = 1,
  });

  /// Returns the list of recent search queries from local storage.
  Future<List<String>> getRecentSearches();

  /// Saves a search query to local history.
  Future<void> saveSearch(String query);

  /// Removes a single search query from history.
  Future<void> removeSearch(String query);

  /// Clears all recent search history.
  Future<void> clearHistory();
}
