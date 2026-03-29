import 'package:cineverse/features/movie_detail/domain/entities/movie_detail_entity.dart';

/// Contract for fetching movie detail data.
abstract class MovieDetailRepository {
  /// Fetch full detail for a movie by slug.
  Future<MovieDetail> getMovieDetail(String slug);
}
