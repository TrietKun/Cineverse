import 'package:dio/dio.dart';

import '../models/movie_model.dart';

/// OPhim API client for movie list endpoints.
///
/// All endpoints are relative to the base URL configured on the shared [Dio].
class MovieRemoteDatasource {
  final Dio _dio;

  MovieRemoteDatasource(this._dio);

  /// GET /danh-sach/phim-moi-cap-nhat — newly updated movies.
  Future<OPhimListResponse> getNewlyUpdated(int page) async {
    final response = await _dio.get(
      '/danh-sach/phim-moi-cap-nhat',
      queryParameters: {'page': page},
    );
    return OPhimListResponse.fromJson(response.data as Map<String, dynamic>);
  }

  /// GET /danh-sach/phim-le — single movies (films).
  Future<OPhimListResponse> getSingleMovies(int page) async {
    final response = await _dio.get(
      '/danh-sach/phim-le',
      queryParameters: {'page': page},
    );
    return OPhimListResponse.fromJson(response.data as Map<String, dynamic>);
  }

  /// GET /danh-sach/phim-bo — TV series.
  Future<OPhimListResponse> getTvSeries(int page) async {
    final response = await _dio.get(
      '/danh-sach/phim-bo',
      queryParameters: {'page': page},
    );
    return OPhimListResponse.fromJson(response.data as Map<String, dynamic>);
  }

  /// GET /danh-sach/hoat-hinh — animation / anime.
  Future<OPhimListResponse> getAnimation(int page) async {
    final response = await _dio.get(
      '/danh-sach/hoat-hinh',
      queryParameters: {'page': page},
    );
    return OPhimListResponse.fromJson(response.data as Map<String, dynamic>);
  }

  /// GET /danh-sach/tv-shows — TV shows.
  Future<OPhimListResponse> getTvShows(int page) async {
    final response = await _dio.get(
      '/danh-sach/tv-shows',
      queryParameters: {'page': page},
    );
    return OPhimListResponse.fromJson(response.data as Map<String, dynamic>);
  }

  /// GET /danh-sach/phim-sap-chieu — upcoming movies.
  Future<OPhimListResponse> getUpcoming(int page) async {
    final response = await _dio.get(
      '/danh-sach/phim-sap-chieu',
      queryParameters: {'page': page},
    );
    return OPhimListResponse.fromJson(response.data as Map<String, dynamic>);
  }

  /// GET /the-loai — list of all genres.
  Future<OPhimCategoryListResponse> getGenres() async {
    final response = await _dio.get('/the-loai');
    return OPhimCategoryListResponse.fromJson(
      response.data as Map<String, dynamic>,
    );
  }

  /// GET /quoc-gia — list of all countries.
  Future<OPhimCountryListResponse> getCountries() async {
    final response = await _dio.get('/quoc-gia');
    return OPhimCountryListResponse.fromJson(
      response.data as Map<String, dynamic>,
    );
  }

  /// GET /danh-sach/{typeSlug} with optional filters.
  Future<OPhimListResponse> getMoviesByType(
    String typeSlug, {
    int page = 1,
    String? category,
    String? country,
    String? year,
    String? sortField,
    String? sortType,
  }) async {
    final queryParameters = <String, dynamic>{
      'page': page,
      if (category != null) 'category': category,
      if (country != null) 'country': country,
      if (year != null) 'year': year,
      if (sortField != null) 'sort_field': sortField,
      if (sortType != null) 'sort_type': sortType,
    };

    final response = await _dio.get(
      '/danh-sach/$typeSlug',
      queryParameters: queryParameters,
    );
    return OPhimListResponse.fromJson(response.data as Map<String, dynamic>);
  }
}
