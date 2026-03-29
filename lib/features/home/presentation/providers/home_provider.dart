import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/network/api_client.dart';
import '../../data/datasources/movie_local_datasource.dart';
import '../../data/datasources/movie_remote_datasource.dart';
import '../../data/repositories/movie_repository_impl.dart';
import '../../domain/entities/movie_entity.dart';
import '../../domain/repositories/movie_repository.dart';
import '../../domain/usecases/get_genres.dart';
import '../../domain/usecases/get_now_playing.dart';
import '../../domain/usecases/get_popular_movies.dart';
import '../../domain/usecases/get_top_rated_movies.dart';
import '../../domain/usecases/get_trending_movies.dart';
import '../../domain/usecases/get_upcoming_movies.dart';

// ---------------------------------------------------------------------------
// Datasource providers
// ---------------------------------------------------------------------------

final movieRemoteDatasourceProvider = Provider<MovieRemoteDatasource>((ref) {
  final dio = ref.watch(dioProvider);
  return MovieRemoteDatasource(dio);
});

final movieLocalDatasourceProvider = Provider<MovieLocalDatasource>((ref) {
  return MovieLocalDatasource();
});

// ---------------------------------------------------------------------------
// Repository provider
// ---------------------------------------------------------------------------

final movieRepositoryProvider = Provider<MovieRepository>((ref) {
  return MovieRepositoryImpl(
    remoteDatasource: ref.watch(movieRemoteDatasourceProvider),
    localDatasource: ref.watch(movieLocalDatasourceProvider),
  );
});

// ---------------------------------------------------------------------------
// Use case providers
// ---------------------------------------------------------------------------

final getNowPlayingUseCaseProvider = Provider<GetNowPlaying>((ref) {
  return GetNowPlaying(ref.watch(movieRepositoryProvider));
});

final getPopularMoviesUseCaseProvider = Provider<GetPopularMovies>((ref) {
  return GetPopularMovies(ref.watch(movieRepositoryProvider));
});

final getTopRatedMoviesUseCaseProvider = Provider<GetTopRatedMovies>((ref) {
  return GetTopRatedMovies(ref.watch(movieRepositoryProvider));
});

final getUpcomingMoviesUseCaseProvider = Provider<GetUpcomingMovies>((ref) {
  return GetUpcomingMovies(ref.watch(movieRepositoryProvider));
});

final getTrendingMoviesUseCaseProvider = Provider<GetTrendingMovies>((ref) {
  return GetTrendingMovies(ref.watch(movieRepositoryProvider));
});

final getGenresUseCaseProvider = Provider<GetGenres>((ref) {
  return GetGenres(ref.watch(movieRepositoryProvider));
});

// ---------------------------------------------------------------------------
// Async data providers
// ---------------------------------------------------------------------------

/// Provides newly updated movies (page 1).
final nowPlayingProvider = FutureProvider.autoDispose<MovieListResult>((ref) {
  return ref.watch(getNowPlayingUseCaseProvider).execute();
});

/// Provides single movies / films (page 1).
final popularMoviesProvider =
    FutureProvider.autoDispose<MovieListResult>((ref) {
  return ref.watch(getPopularMoviesUseCaseProvider).execute();
});

/// Provides TV series (page 1).
final topRatedMoviesProvider =
    FutureProvider.autoDispose<MovieListResult>((ref) {
  return ref.watch(getTopRatedMoviesUseCaseProvider).execute();
});

/// Provides upcoming movies (page 1).
final upcomingMoviesProvider =
    FutureProvider.autoDispose<MovieListResult>((ref) {
  return ref.watch(getUpcomingMoviesUseCaseProvider).execute();
});

/// Provides animation / anime (page 1).
final trendingMoviesProvider =
    FutureProvider.autoDispose<MovieListResult>((ref) {
  return ref.watch(getTrendingMoviesUseCaseProvider).execute();
});

/// Provides genres.
final genresProvider = FutureProvider.autoDispose<List<Category>>((ref) {
  return ref.watch(getGenresUseCaseProvider).execute();
});

/// Convenience provider: extracts the first newly-updated movies for the
/// featured banner hero display.
final featuredMoviesProvider =
    Provider.autoDispose<AsyncValue<List<Movie>>>((ref) {
  final nowPlaying = ref.watch(nowPlayingProvider);
  return nowPlaying.whenData((result) {
    return result.movies.take(5).toList();
  });
});

// ---------------------------------------------------------------------------
// Paginated providers (family) for the "See All" screen
// ---------------------------------------------------------------------------

/// Category enum used by the paginated provider family.
enum MovieCategory {
  newlyUpdated,
  singleMovies,
  tvSeries,
  animation,
  upcoming,
}

/// Fetches a specific page of movies for a given category.
final moviesByCategoryProvider = FutureProvider.autoDispose
    .family<MovieListResult, ({MovieCategory category, int page})>(
  (ref, params) {
    final repository = ref.watch(movieRepositoryProvider);
    switch (params.category) {
      case MovieCategory.newlyUpdated:
        return repository.getNewlyUpdated(page: params.page);
      case MovieCategory.singleMovies:
        return repository.getSingleMovies(page: params.page);
      case MovieCategory.tvSeries:
        return repository.getTvSeries(page: params.page);
      case MovieCategory.animation:
        return repository.getAnimation(page: params.page);
      case MovieCategory.upcoming:
        return repository.getUpcoming(page: params.page);
    }
  },
);
