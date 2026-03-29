import 'package:cineverse/features/watchlist/data/datasources/watchlist_local_datasource.dart';
import 'package:cineverse/features/watchlist/data/models/watchlist_models.dart';
import 'package:cineverse/features/watchlist/domain/entities/watchlist_entity.dart';
import 'package:cineverse/features/watchlist/domain/repositories/watchlist_repository.dart';

/// Local-only watchlist repository (OPhim has no account system).
class WatchlistRepositoryImpl implements WatchlistRepository {
  final WatchlistLocalDatasource _localDatasource;

  WatchlistRepositoryImpl({
    required WatchlistLocalDatasource localDatasource,
  }) : _localDatasource = localDatasource;

  @override
  Future<List<WatchlistItem>> getWatchlist() async {
    return _localDatasource.getAll().map((m) => m.toEntity()).toList();
  }

  @override
  Future<void> addToWatchlist(WatchlistItem movie) async {
    final model = WatchlistItemModel(
      slug: movie.slug,
      title: movie.title,
      thumbUrl: movie.thumbUrl,
      posterUrl: movie.posterUrl,
      voteAverage: movie.voteAverage,
      year: movie.year,
      quality: movie.quality,
      lang: movie.lang,
      episodeCurrent: movie.episodeCurrent,
      addedAt: DateTime.now(),
    );
    await _localDatasource.addItem(model);
  }

  @override
  Future<void> removeFromWatchlist(String slug) async {
    await _localDatasource.removeItem(slug);
  }

  @override
  bool isInWatchlist(String slug) {
    return _localDatasource.isInWatchlist(slug);
  }
}
