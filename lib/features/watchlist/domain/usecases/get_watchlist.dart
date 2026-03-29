import 'package:cineverse/features/watchlist/domain/entities/watchlist_entity.dart';
import 'package:cineverse/features/watchlist/domain/repositories/watchlist_repository.dart';

/// Retrieves all movies in the user's watchlist.
class GetWatchlistUseCase {
  final WatchlistRepository _repository;

  GetWatchlistUseCase(this._repository);

  /// Returns the full watchlist, ordered by most recently added.
  Future<List<WatchlistItem>> execute() {
    return _repository.getWatchlist();
  }
}
