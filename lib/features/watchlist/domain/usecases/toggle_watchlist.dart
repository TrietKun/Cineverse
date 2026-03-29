import 'package:cineverse/features/watchlist/domain/entities/watchlist_entity.dart';
import 'package:cineverse/features/watchlist/domain/repositories/watchlist_repository.dart';

/// Adds or removes a movie from the watchlist based on its current state.
class ToggleWatchlistUseCase {
  final WatchlistRepository _repository;

  ToggleWatchlistUseCase(this._repository);

  /// Returns `true` if added, `false` if removed.
  Future<bool> execute(WatchlistItem movie) async {
    if (_repository.isInWatchlist(movie.slug)) {
      await _repository.removeFromWatchlist(movie.slug);
      return false;
    } else {
      await _repository.addToWatchlist(movie);
      return true;
    }
  }
}
