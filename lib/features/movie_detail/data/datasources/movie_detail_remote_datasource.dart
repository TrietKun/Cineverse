import 'package:dio/dio.dart';

import 'package:cineverse/features/movie_detail/data/models/movie_detail_model.dart';

class MovieDetailRemoteDataSource {
  final Dio _dio;

  MovieDetailRemoteDataSource(this._dio);

  /// GET /phim/{slug} — fetch full movie detail by slug.
  Future<OPhimDetailResponse> getMovieDetail(String slug) async {
    final response = await _dio.get('/phim/$slug');
    return OPhimDetailResponse.fromJson(
      response.data as Map<String, dynamic>,
    );
  }
}
