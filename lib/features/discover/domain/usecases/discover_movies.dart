import 'package:cineverse/features/discover/domain/entities/discover_filter_entity.dart';
import 'package:cineverse/features/discover/domain/repositories/discover_repository.dart';
import 'package:cineverse/features/home/domain/entities/movie_entity.dart';

/// Discovers movies using configurable filter parameters.
class DiscoverMovies {
  final DiscoverRepository _repository;

  const DiscoverMovies(this._repository);

  Future<MovieListResult> execute({
    required DiscoverFilter filter,
  }) {
    return _repository.discoverMovies(filter: filter);
  }
}
