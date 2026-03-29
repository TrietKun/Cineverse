import 'package:cineverse/features/discover/domain/entities/discover_filter_entity.dart';
import 'package:cineverse/features/home/domain/entities/movie_entity.dart';

/// Abstract contract for discover data access.
abstract class DiscoverRepository {
  /// Discovers movies matching the given [filter] criteria.
  Future<MovieListResult> discoverMovies({
    required DiscoverFilter filter,
  });

  /// Get movies by genre slug.
  Future<MovieListResult> getMoviesByGenre(String genreSlug, {int page = 1});

  /// Get movies by country slug.
  Future<MovieListResult> getMoviesByCountry(String countrySlug,
      {int page = 1});
}
