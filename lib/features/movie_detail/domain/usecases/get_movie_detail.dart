import 'package:cineverse/features/movie_detail/domain/entities/movie_detail_entity.dart';
import 'package:cineverse/features/movie_detail/domain/repositories/movie_detail_repository.dart';

/// Fetches full movie detail by slug.
class GetMovieDetail {
  final MovieDetailRepository _repository;

  const GetMovieDetail(this._repository);

  Future<MovieDetail> execute(String slug) {
    return _repository.getMovieDetail(slug);
  }
}
