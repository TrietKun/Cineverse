import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:cineverse/core/network/api_client.dart';
import 'package:cineverse/features/home/domain/entities/movie_entity.dart';
import 'package:cineverse/features/search/data/datasources/search_local_datasource.dart';
import 'package:cineverse/features/search/data/datasources/search_remote_datasource.dart';
import 'package:cineverse/features/search/data/repositories/search_repository_impl.dart';
import 'package:cineverse/features/search/domain/repositories/search_repository.dart';

// ---------------------------------------------------------------------------
// Data sources
// ---------------------------------------------------------------------------

final searchLocalDataSourceProvider = Provider<SearchLocalDataSource>((ref) {
  return SearchLocalDataSource();
});

final searchRemoteDataSourceProvider = Provider<SearchRemoteDataSource>((ref) {
  return SearchRemoteDataSource(ref.read(dioProvider));
});

// ---------------------------------------------------------------------------
// Repository
// ---------------------------------------------------------------------------

final searchRepositoryProvider = Provider<SearchRepository>((ref) {
  return SearchRepositoryImpl(
    remoteDataSource: ref.read(searchRemoteDataSourceProvider),
    localDataSource: ref.read(searchLocalDataSourceProvider),
  );
});

// ---------------------------------------------------------------------------
// Search query (drives the search)
// ---------------------------------------------------------------------------

final searchQueryProvider = StateProvider<String>((ref) => '');

// ---------------------------------------------------------------------------
// Search state
// ---------------------------------------------------------------------------

class SearchState {
  final bool isLoading;
  final List<Movie> results;
  final String? errorMessage;
  final int currentPage;
  final int totalPages;
  final bool isLoadingMore;

  const SearchState({
    this.isLoading = false,
    this.results = const [],
    this.errorMessage,
    this.currentPage = 1,
    this.totalPages = 1,
    this.isLoadingMore = false,
  });

  bool get hasMore => currentPage < totalPages;

  SearchState copyWith({
    bool? isLoading,
    List<Movie>? results,
    String? errorMessage,
    int? currentPage,
    int? totalPages,
    bool? isLoadingMore,
  }) {
    return SearchState(
      isLoading: isLoading ?? this.isLoading,
      results: results ?? this.results,
      errorMessage: errorMessage,
      currentPage: currentPage ?? this.currentPage,
      totalPages: totalPages ?? this.totalPages,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }
}

// ---------------------------------------------------------------------------
// Search notifier with debounce
// ---------------------------------------------------------------------------

class SearchNotifier extends Notifier<SearchState> {
  late final SearchRepository _repository;
  Timer? _debounceTimer;
  String _lastQuery = '';

  @override
  SearchState build() {
    _repository = ref.read(searchRepositoryProvider);

    ref.listen(searchQueryProvider, (previous, next) {
      _onQueryChanged(next);
    });

    ref.onDispose(() {
      _debounceTimer?.cancel();
    });

    return const SearchState();
  }

  void _onQueryChanged(String query) {
    _debounceTimer?.cancel();

    final trimmed = query.trim();
    if (trimmed.isEmpty) {
      _lastQuery = '';
      state = const SearchState();
      return;
    }

    state = state.copyWith(isLoading: true, errorMessage: null);

    _debounceTimer = Timer(const Duration(milliseconds: 300), () {
      _performSearch(trimmed);
    });
  }

  Future<void> _performSearch(String query) async {
    _lastQuery = query;

    try {
      final result = await _repository.searchMovies(query: query, page: 1);

      if (_lastQuery == query) {
        state = SearchState(
          results: result.movies,
          currentPage: result.page,
          totalPages: result.totalPages,
        );
      }

      await _repository.saveSearch(query);
    } catch (e) {
      if (_lastQuery == query) {
        state = state.copyWith(
          isLoading: false,
          errorMessage: e.toString(),
        );
      }
    }
  }

  Future<void> loadNextPage() async {
    if (state.isLoadingMore || !state.hasMore || _lastQuery.isEmpty) return;

    state = state.copyWith(isLoadingMore: true);

    try {
      final result = await _repository.searchMovies(
        query: _lastQuery,
        page: state.currentPage + 1,
      );

      state = state.copyWith(
        results: [...state.results, ...result.movies],
        currentPage: result.page,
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

  void clearSearch() {
    _debounceTimer?.cancel();
    _lastQuery = '';
    ref.read(searchQueryProvider.notifier).state = '';
    state = const SearchState();
  }
}

final searchNotifierProvider =
    NotifierProvider<SearchNotifier, SearchState>(SearchNotifier.new);

// ---------------------------------------------------------------------------
// Recent searches
// ---------------------------------------------------------------------------

final recentSearchesProvider = FutureProvider.autoDispose<List<String>>((ref) {
  final repository = ref.read(searchRepositoryProvider);
  return repository.getRecentSearches();
});
