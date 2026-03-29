import '../entities/movie_entity.dart';
import '../repositories/movie_repository.dart';

/// Fetches animation / anime (OPhim "hoat-hinh").
class GetTrendingMovies {
  final MovieRepository _repository;

  GetTrendingMovies(this._repository);

  Future<MovieListResult> execute({int page = 1}) {
    return _repository.getAnimation(page: page);
  }
}
