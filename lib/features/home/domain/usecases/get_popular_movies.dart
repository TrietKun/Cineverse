import '../entities/movie_entity.dart';
import '../repositories/movie_repository.dart';

/// Fetches single movies / films (OPhim "phim-le").
class GetPopularMovies {
  final MovieRepository _repository;

  GetPopularMovies(this._repository);

  Future<MovieListResult> execute({int page = 1}) {
    return _repository.getSingleMovies(page: page);
  }
}
