import 'package:cineverse/features/home/domain/entities/movie_entity.dart';
import 'package:cineverse/features/search/domain/repositories/search_repository.dart';

/// Searches movies by keyword (OPhim only has movie search, no multi-search).
class SearchMulti {
  final SearchRepository _repository;

  const SearchMulti(this._repository);

  Future<MovieListResult> execute({
    required String query,
    int page = 1,
  }) {
    return _repository.searchMovies(query: query, page: page);
  }
}
