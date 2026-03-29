import '../entities/movie_entity.dart';

/// Abstract contract for movie data access.
abstract class MovieRepository {
  /// Returns newly updated movies.
  Future<MovieListResult> getNewlyUpdated({int page = 1});

  /// Returns single movies (phim lẻ).
  Future<MovieListResult> getSingleMovies({int page = 1});

  /// Returns TV series (phim bộ).
  Future<MovieListResult> getTvSeries({int page = 1});

  /// Returns animation / anime.
  Future<MovieListResult> getAnimation({int page = 1});

  /// Returns TV shows.
  Future<MovieListResult> getTvShows({int page = 1});

  /// Returns upcoming movies.
  Future<MovieListResult> getUpcoming({int page = 1});

  /// Returns the full list of genres.
  Future<List<Category>> getGenres();

  /// Returns the full list of countries.
  Future<List<Country>> getCountries();
}
