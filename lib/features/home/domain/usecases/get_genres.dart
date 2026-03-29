import '../entities/movie_entity.dart';
import '../repositories/movie_repository.dart';

/// Fetches the full list of genres from OPhim.
class GetGenres {
  final MovieRepository _repository;

  GetGenres(this._repository);

  Future<List<Category>> execute() {
    return _repository.getGenres();
  }
}
