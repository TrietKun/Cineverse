import 'package:cineverse/features/home/data/models/movie_model.dart';

/// OPhim search response reuses the same list response format.
/// /v1/api/tim-kiem?keyword={query}&page={n}
///
/// The response has the same structure as list endpoints.
typedef OPhimSearchResponse = OPhimListResponse;
