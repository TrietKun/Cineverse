import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:cineverse/core/network/api_client.dart';
import 'package:cineverse/features/discover/data/datasources/discover_remote_datasource.dart';
import 'package:cineverse/features/discover/data/repositories/discover_repository_impl.dart';
import 'package:cineverse/features/discover/domain/entities/discover_filter_entity.dart';
import 'package:cineverse/features/discover/domain/repositories/discover_repository.dart';
import 'package:cineverse/features/home/domain/entities/movie_entity.dart';
import 'package:cineverse/features/home/presentation/providers/home_provider.dart';

// ---------------------------------------------------------------------------
// Data source & repository providers
// ---------------------------------------------------------------------------

final discoverRemoteDataSourceProvider =
    Provider<DiscoverRemoteDataSource>((ref) {
  return DiscoverRemoteDataSource(ref.read(dioProvider));
});

final discoverRepositoryProvider = Provider<DiscoverRepository>((ref) {
  return DiscoverRepositoryImpl(
    remoteDataSource: ref.read(discoverRemoteDataSourceProvider),
  );
});

// ---------------------------------------------------------------------------
// Discover state
// ---------------------------------------------------------------------------

class DiscoverState {
  final bool isLoading;
  final List<Movie> movies;
  final String? errorMessage;
  final DiscoverFilter filter;
  final int totalPages;
  final bool isLoadingMore;

  const DiscoverState({
    this.isLoading = false,
    this.movies = const [],
    this.errorMessage,
    this.filter = const DiscoverFilter(),
    this.totalPages = 1,
    this.isLoadingMore = false,
  });

  bool get hasMore => filter.page < totalPages;

  DiscoverState copyWith({
    bool? isLoading,
    List<Movie>? movies,
    String? errorMessage,
    DiscoverFilter? filter,
    int? totalPages,
    bool? isLoadingMore,
  }) {
    return DiscoverState(
      isLoading: isLoading ?? this.isLoading,
      movies: movies ?? this.movies,
      errorMessage: errorMessage,
      filter: filter ?? this.filter,
      totalPages: totalPages ?? this.totalPages,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }
}

// ---------------------------------------------------------------------------
// Filter notifier
// ---------------------------------------------------------------------------

class DiscoverFilterNotifier extends Notifier<DiscoverFilter> {
  @override
  DiscoverFilter build() {
    return const DiscoverFilter();
  }

  void setCategorySlug(String? slug) {
    state = state.copyWith(
      categorySlug: slug,
      clearCategory: slug == null,
      page: 1,
    );
  }

  void setCountrySlug(String? slug) {
    state = state.copyWith(
      countrySlug: slug,
      clearCountry: slug == null,
      page: 1,
    );
  }

  void setYear(String? year) {
    state = state.copyWith(
      year: year,
      clearYear: year == null,
      page: 1,
    );
  }

  void setSort(String sortField, String sortType) {
    state = state.copyWith(sortField: sortField, sortType: sortType, page: 1);
  }

  void setTypeSlug(String typeSlug) {
    state = state.copyWith(typeSlug: typeSlug, page: 1);
  }

  void resetFilters() {
    state = const DiscoverFilter();
  }
}

final discoverFilterProvider =
    NotifierProvider<DiscoverFilterNotifier, DiscoverFilter>(
  DiscoverFilterNotifier.new,
);

// ---------------------------------------------------------------------------
// Discover results notifier (paginated)
// ---------------------------------------------------------------------------

class DiscoverNotifier extends Notifier<DiscoverState> {
  late final DiscoverRepository _repository;

  @override
  DiscoverState build() {
    _repository = ref.read(discoverRepositoryProvider);

    ref.listen(discoverFilterProvider, (previous, next) {
      _fetchMovies(next);
    });

    Future.microtask(() {
      final filter = ref.read(discoverFilterProvider);
      _fetchMovies(filter);
    });

    return const DiscoverState(isLoading: true);
  }

  Future<void> _fetchMovies(DiscoverFilter filter) async {
    state = state.copyWith(
      isLoading: true,
      errorMessage: null,
      filter: filter.resetPage(),
    );

    try {
      final result = await _repository.discoverMovies(
        filter: filter.resetPage(),
      );
      state = state.copyWith(
        isLoading: false,
        movies: result.movies,
        filter: filter.copyWith(page: result.page),
        totalPages: result.totalPages,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: e.toString(),
      );
    }
  }

  Future<void> loadNextPage() async {
    if (state.isLoadingMore || !state.hasMore) return;

    state = state.copyWith(isLoadingMore: true);

    try {
      final nextFilter = state.filter.copyWith(
        page: state.filter.page + 1,
      );
      final result = await _repository.discoverMovies(filter: nextFilter);

      state = state.copyWith(
        movies: [...state.movies, ...result.movies],
        filter: nextFilter.copyWith(page: result.page),
        totalPages: result.totalPages,
        isLoadingMore: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoadingMore: false,
        errorMessage: e.toString(),
      );
    }
  }

  Future<void> refresh() async {
    final filter = ref.read(discoverFilterProvider);
    await _fetchMovies(filter);
  }
}

final discoverNotifierProvider =
    NotifierProvider<DiscoverNotifier, DiscoverState>(DiscoverNotifier.new);

// ---------------------------------------------------------------------------
// Genre & country providers (fetched from OPhim API)
// ---------------------------------------------------------------------------

/// Provides the full list of OPhim genres (fetched from API).
final discoverGenresProvider =
    FutureProvider.autoDispose<List<Category>>((ref) {
  return ref.watch(movieRepositoryProvider).getGenres();
});

/// Provides the full list of OPhim countries (fetched from API).
final discoverCountriesProvider =
    FutureProvider.autoDispose<List<Country>>((ref) {
  return ref.watch(movieRepositoryProvider).getCountries();
});
