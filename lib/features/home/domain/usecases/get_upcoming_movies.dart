import '../entities/movie_entity.dart';
import '../repositories/movie_repository.dart';

/// Fetches upcoming movies (OPhim "phim-sap-chieu").
class GetUpcomingMovies {
  final MovieRepository _repository;

  GetUpcomingMovies(this._repository);

  Future<MovieListResult> execute({int page = 1}) {
    return _repository.getUpcoming(page: page);
  }
}
