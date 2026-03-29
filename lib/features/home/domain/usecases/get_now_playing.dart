import '../entities/movie_entity.dart';
import '../repositories/movie_repository.dart';

/// Fetches newly updated movies (OPhim "phim-moi-cap-nhat").
class GetNowPlaying {
  final MovieRepository _repository;

  GetNowPlaying(this._repository);

  Future<MovieListResult> execute({int page = 1}) {
    return _repository.getNewlyUpdated(page: page);
  }
}
