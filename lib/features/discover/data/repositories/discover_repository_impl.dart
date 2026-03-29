import 'package:cineverse/features/discover/data/datasources/discover_remote_datasource.dart';
import 'package:cineverse/features/discover/domain/entities/discover_filter_entity.dart';
import 'package:cineverse/features/discover/domain/repositories/discover_repository.dart';
import 'package:cineverse/features/home/domain/entities/movie_entity.dart';

/// Concrete implementation of [DiscoverRepository].
class DiscoverRepositoryImpl implements DiscoverRepository {
  final DiscoverRemoteDataSource _remoteDataSource;

  DiscoverRepositoryImpl({
    required DiscoverRemoteDataSource remoteDataSource,
  }) : _remoteDataSource = remoteDataSource;

  @override
  Future<MovieListResult> discoverMovies({
    required DiscoverFilter filter,
  }) async {
    final response = await _remoteDataSource.discoverMovies(
      typeSlug: filter.typeSlug,
      category: filter.categorySlug,
      country: filter.countrySlug,
      year: filter.year,
      sortField: filter.sortField,
      sortType: filter.sortType,
      page: filter.page,
    );
    return response.toEntity();
  }

  @override
  Future<MovieListResult> getMoviesByGenre(
    String genreSlug, {
    int page = 1,
  }) async {
    final response =
        await _remoteDataSource.getMoviesByGenre(genreSlug, page: page);
    return response.toEntity();
  }

  @override
  Future<MovieListResult> getMoviesByCountry(
    String countrySlug, {
    int page = 1,
  }) async {
    final response =
        await _remoteDataSource.getMoviesByCountry(countrySlug, page: page);
    return response.toEntity();
  }
}
