import 'package:cineverse/features/home/domain/entities/movie_entity.dart';
import 'package:cineverse/features/search/data/datasources/search_local_datasource.dart';
import 'package:cineverse/features/search/data/datasources/search_remote_datasource.dart';
import 'package:cineverse/features/search/domain/repositories/search_repository.dart';

/// Concrete implementation of [SearchRepository].
class SearchRepositoryImpl implements SearchRepository {
  final SearchRemoteDataSource _remoteDataSource;
  final SearchLocalDataSource _localDataSource;

  SearchRepositoryImpl({
    required SearchRemoteDataSource remoteDataSource,
    required SearchLocalDataSource localDataSource,
  })  : _remoteDataSource = remoteDataSource,
        _localDataSource = localDataSource;

  @override
  Future<MovieListResult> searchMovies({
    required String query,
    int page = 1,
  }) async {
    final response = await _remoteDataSource.searchMovies(query, page);
    return response.toEntity();
  }

  @override
  Future<List<String>> getRecentSearches() {
    return _localDataSource.getRecentSearches();
  }

  @override
  Future<void> saveSearch(String query) {
    return _localDataSource.saveSearch(query);
  }

  @override
  Future<void> removeSearch(String query) {
    return _localDataSource.removeSearch(query);
  }

  @override
  Future<void> clearHistory() {
    return _localDataSource.clearHistory();
  }
}
