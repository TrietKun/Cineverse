import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';

import 'package:cineverse/core/constants/app_constants.dart';
import 'package:cineverse/features/watchlist/data/datasources/watchlist_local_datasource.dart';
import 'package:cineverse/features/watchlist/domain/entities/watchlist_entity.dart';
import 'package:cineverse/features/watchlist/domain/usecases/get_watchlist.dart';
import 'package:cineverse/features/watchlist/domain/usecases/toggle_watchlist.dart';
import 'package:cineverse/features/watchlist/data/repositories/watchlist_repository_impl.dart';
import 'package:cineverse/features/watchlist/domain/repositories/watchlist_repository.dart';

// ---------------------------------------------------------------------------
// Infrastructure Providers
// ---------------------------------------------------------------------------

final watchlistBoxProvider = Provider<Box<dynamic>>((ref) {
  return Hive.box(AppConstants.watchlistBox);
});

final watchlistLocalDatasourceProvider =
    Provider<WatchlistLocalDatasource>((ref) {
  return WatchlistLocalDatasource(ref.watch(watchlistBoxProvider));
});

// ---------------------------------------------------------------------------
// Repository Provider
// ---------------------------------------------------------------------------

final watchlistRepositoryProvider = Provider<WatchlistRepository>((ref) {
  return WatchlistRepositoryImpl(
    localDatasource: ref.watch(watchlistLocalDatasourceProvider),
  );
});

// ---------------------------------------------------------------------------
// Use-case Providers
// ---------------------------------------------------------------------------

final getWatchlistUseCaseProvider = Provider<GetWatchlistUseCase>((ref) {
  return GetWatchlistUseCase(ref.watch(watchlistRepositoryProvider));
});

final toggleWatchlistUseCaseProvider =
    Provider<ToggleWatchlistUseCase>((ref) {
  return ToggleWatchlistUseCase(ref.watch(watchlistRepositoryProvider));
});

// ---------------------------------------------------------------------------
// Watchlist Notifier
// ---------------------------------------------------------------------------

class WatchlistNotifier
    extends StateNotifier<AsyncValue<List<WatchlistItem>>> {
  final GetWatchlistUseCase _getWatchlist;
  final ToggleWatchlistUseCase _toggleWatchlist;

  WatchlistNotifier({
    required GetWatchlistUseCase getWatchlist,
    required ToggleWatchlistUseCase toggleWatchlist,
  })  : _getWatchlist = getWatchlist,
        _toggleWatchlist = toggleWatchlist,
        super(const AsyncValue.loading()) {
    loadWatchlist();
  }

  Future<void> loadWatchlist() async {
    state = const AsyncValue.loading();
    try {
      final items = await _getWatchlist.execute();
      state = AsyncValue.data(items);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<bool> toggleWatchlist(WatchlistItem movie) async {
    final wasAdded = await _toggleWatchlist.execute(movie);
    await loadWatchlist();
    return wasAdded;
  }
}

// ---------------------------------------------------------------------------
// Public Providers
// ---------------------------------------------------------------------------

final watchlistProvider = StateNotifierProvider<WatchlistNotifier,
    AsyncValue<List<WatchlistItem>>>((ref) {
  return WatchlistNotifier(
    getWatchlist: ref.watch(getWatchlistUseCaseProvider),
    toggleWatchlist: ref.watch(toggleWatchlistUseCaseProvider),
  );
});

/// Returns `true` if a given movie slug is in the watchlist.
final isInWatchlistProvider = Provider.family<bool, String>((ref, slug) {
  final repository = ref.watch(watchlistRepositoryProvider);
  ref.watch(watchlistProvider);
  return repository.isInWatchlist(slug);
});
