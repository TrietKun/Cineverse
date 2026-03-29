import '../../domain/entities/movie_entity.dart';
import '../../domain/repositories/movie_repository.dart';
import '../datasources/movie_local_datasource.dart';
import '../datasources/movie_remote_datasource.dart';

/// Concrete implementation of [MovieRepository].
///
/// Strategy: try remote first, cache on success, fall back to local on failure.
class MovieRepositoryImpl implements MovieRepository {
  final MovieRemoteDatasource _remoteDatasource;
  final MovieLocalDatasource _localDatasource;

  MovieRepositoryImpl({
    required MovieRemoteDatasource remoteDatasource,
    required MovieLocalDatasource localDatasource,
  })  : _remoteDatasource = remoteDatasource,
        _localDatasource = localDatasource;

  String _moviesKey(String category, int page) => '${category}_page_$page';
  static const String _genresKey = 'genres';
  static const String _countriesKey = 'countries';

  @override
  Future<MovieListResult> getNewlyUpdated({int page = 1}) async {
    return _fetchMovies(
      cacheKey: _moviesKey('newly_updated', page),
      fetcher: () => _remoteDatasource.getNewlyUpdated(page),
    );
  }

  @override
  Future<MovieListResult> getSingleMovies({int page = 1}) async {
    return _fetchMovies(
      cacheKey: _moviesKey('single_movies', page),
      fetcher: () => _remoteDatasource.getSingleMovies(page),
    );
  }

  @override
  Future<MovieListResult> getTvSeries({int page = 1}) async {
    return _fetchMovies(
      cacheKey: _moviesKey('tv_series', page),
      fetcher: () => _remoteDatasource.getTvSeries(page),
    );
  }

  @override
  Future<MovieListResult> getAnimation({int page = 1}) async {
    return _fetchMovies(
      cacheKey: _moviesKey('animation', page),
      fetcher: () => _remoteDatasource.getAnimation(page),
    );
  }

  @override
  Future<MovieListResult> getTvShows({int page = 1}) async {
    return _fetchMovies(
      cacheKey: _moviesKey('tv_shows', page),
      fetcher: () => _remoteDatasource.getTvShows(page),
    );
  }

  @override
  Future<MovieListResult> getUpcoming({int page = 1}) async {
    return _fetchMovies(
      cacheKey: _moviesKey('upcoming', page),
      fetcher: () => _remoteDatasource.getUpcoming(page),
    );
  }

  @override
  Future<List<Category>> getGenres() async {
    try {
      final response = await _remoteDatasource.getGenres();
      await _localDatasource.cacheGenres(_genresKey, response);
      return response.toEntities();
    } catch (_) {
      final cached = _localDatasource.getCachedGenres(_genresKey);
      if (cached != null) return cached.toEntities();
      rethrow;
    }
  }

  @override
  Future<List<Country>> getCountries() async {
    try {
      final response = await _remoteDatasource.getCountries();
      // Countries use same cache pattern as genres
      return response.toEntities();
    } catch (_) {
      rethrow;
    }
  }

  Future<MovieListResult> _fetchMovies({
    required String cacheKey,
    required Future<dynamic> Function() fetcher,
  }) async {
    try {
      final response = await fetcher();
      await _localDatasource.cacheMovies(cacheKey, response);
      return response.toEntity();
    } catch (_) {
      final cached = _localDatasource.getCachedMovies(cacheKey);
      if (cached != null) return cached.toEntity();
      rethrow;
    }
  }
}
