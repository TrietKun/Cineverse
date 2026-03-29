import 'package:cineverse/features/movie_detail/data/datasources/movie_detail_remote_datasource.dart';
import 'package:cineverse/features/movie_detail/domain/entities/movie_detail_entity.dart';
import 'package:cineverse/features/movie_detail/domain/repositories/movie_detail_repository.dart';

/// Network-backed implementation of [MovieDetailRepository].
class MovieDetailRepositoryImpl implements MovieDetailRepository {
  final MovieDetailRemoteDataSource _remoteDataSource;

  MovieDetailRepositoryImpl({
    required MovieDetailRemoteDataSource remoteDataSource,
  }) : _remoteDataSource = remoteDataSource;

  @override
  Future<MovieDetail> getMovieDetail(String slug) async {
    final response = await _remoteDataSource.getMovieDetail(slug);
    return response.toEntity();
  }
}
