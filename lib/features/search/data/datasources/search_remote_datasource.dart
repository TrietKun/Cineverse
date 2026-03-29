import 'package:dio/dio.dart';

import 'package:cineverse/features/home/data/models/movie_model.dart';

class SearchRemoteDataSource {
  final Dio _dio;

  SearchRemoteDataSource(this._dio);

  /// GET /tim-kiem?keyword={query}&page={page}
  /// Search movies by keyword.
  Future<OPhimListResponse> searchMovies(String query, int page) async {
    final response = await _dio.get(
      '/tim-kiem',
      queryParameters: {'keyword': query, 'page': page},
    );
    return OPhimListResponse.fromJson(
      response.data as Map<String, dynamic>,
    );
  }
}
