import 'package:cineverse/features/watchlist/domain/entities/watchlist_entity.dart';

/// Contract for watchlist data access (local-only, no remote sync).
abstract class WatchlistRepository {
  Future<List<WatchlistItem>> getWatchlist();
  Future<void> addToWatchlist(WatchlistItem movie);
  Future<void> removeFromWatchlist(String slug);
  bool isInWatchlist(String slug);
}
