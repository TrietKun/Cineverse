import 'package:cineverse/features/home/domain/entities/movie_entity.dart';
import 'package:cineverse/features/search/domain/repositories/search_repository.dart';

/// Searches for movies matching a query string.
class SearchMovies {
  final SearchRepository _repository;

  const SearchMovies(this._repository);

  Future<MovieListResult> execute({
    required String query,
    int page = 1,
  }) {
    return _repository.searchMovies(query: query, page: page);
  }
}
