import 'package:cineverse/features/home/domain/entities/movie_entity.dart';

/// Wraps a paginated list of search results (same as MovieListResult).
class SearchListResult {
  final List<Movie> results;
  final int page;
  final int totalPages;

  const SearchListResult({
    required this.results,
    required this.page,
    required this.totalPages,
  });
}
