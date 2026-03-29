import 'package:dio/dio.dart';

import 'package:cineverse/features/home/data/models/movie_model.dart';

class DiscoverRemoteDataSource {
  final Dio _dio;

  DiscoverRemoteDataSource(this._dio);

  /// Discovers movies using OPhim list endpoint with filters.
  ///
  /// GET /danh-sach/{typeSlug}?category=...&country=...&year=...
  Future<OPhimListResponse> discoverMovies({
    required String typeSlug,
    String? category,
    String? country,
    String? year,
    String? sortField,
    String? sortType,
    int page = 1,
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
    return OPhimListResponse.fromJson(
      response.data as Map<String, dynamic>,
    );
  }

  /// GET /the-loai/{genreSlug}?page={n}
  /// Movies by genre.
  Future<OPhimListResponse> getMoviesByGenre(
    String genreSlug, {
    int page = 1,
  }) async {
    final response = await _dio.get(
      '/the-loai/$genreSlug',
      queryParameters: {'page': page},
    );
    return OPhimListResponse.fromJson(
      response.data as Map<String, dynamic>,
    );
  }

  /// GET /quoc-gia/{countrySlug}?page={n}
  /// Movies by country.
  Future<OPhimListResponse> getMoviesByCountry(
    String countrySlug, {
    int page = 1,
  }) async {
    final response = await _dio.get(
      '/quoc-gia/$countrySlug',
      queryParameters: {'page': page},
    );
    return OPhimListResponse.fromJson(
      response.data as Map<String, dynamic>,
    );
  }
}
