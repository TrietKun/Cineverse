import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:cineverse/core/network/api_client.dart';
import 'package:cineverse/features/movie_detail/data/datasources/movie_detail_remote_datasource.dart';
import 'package:cineverse/features/movie_detail/data/repositories/movie_detail_repository_impl.dart';
import 'package:cineverse/features/movie_detail/domain/entities/movie_detail_entity.dart';
import 'package:cineverse/features/movie_detail/domain/repositories/movie_detail_repository.dart';

// ---------------------------------------------------------------------------
// Data-layer providers
// ---------------------------------------------------------------------------

final movieDetailRemoteDataSourceProvider =
    Provider<MovieDetailRemoteDataSource>((ref) {
  return MovieDetailRemoteDataSource(ref.watch(dioProvider));
});

final movieDetailRepositoryProvider = Provider<MovieDetailRepository>((ref) {
  return MovieDetailRepositoryImpl(
    remoteDataSource: ref.watch(movieDetailRemoteDataSourceProvider),
  );
});

// ---------------------------------------------------------------------------
// Presentation-layer providers (slug-based)
// ---------------------------------------------------------------------------

/// Fetches full movie detail by slug.
final movieDetailProvider =
    FutureProvider.autoDispose.family<MovieDetail, String>((ref, slug) async {
  final repository = ref.watch(movieDetailRepositoryProvider);
  return repository.getMovieDetail(slug);
});
