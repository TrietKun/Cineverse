import '../entities/movie_entity.dart';
import '../repositories/movie_repository.dart';

/// Fetches TV series (OPhim "phim-bo").
class GetTopRatedMovies {
  final MovieRepository _repository;

  GetTopRatedMovies(this._repository);

  Future<MovieListResult> execute({int page = 1}) {
    return _repository.getTvSeries(page: page);
  }
}
