import 'package:cineverse/features/home/domain/entities/movie_entity.dart';
import 'package:cineverse/features/watchlist/domain/entities/watchlist_entity.dart';

// ---------------------------------------------------------------------------
// Watchlist Item Model (local storage)
// ---------------------------------------------------------------------------

class WatchlistItemModel {
  final String slug;
  final String title;
  final String? thumbUrl;
  final String? posterUrl;
  final double voteAverage;
  final int year;
  final String quality;
  final String lang;
  final String episodeCurrent;
  final DateTime? addedAt;

  const WatchlistItemModel({
    required this.slug,
    required this.title,
    this.thumbUrl,
    this.posterUrl,
    this.voteAverage = 0.0,
    this.year = 0,
    this.quality = '',
    this.lang = '',
    this.episodeCurrent = '',
    this.addedAt,
  });

  factory WatchlistItemModel.fromJson(Map<String, dynamic> json) {
    return WatchlistItemModel(
      slug: json['slug']?.toString() ?? '',
      title: json['title']?.toString() ?? '',
      thumbUrl: json['thumb_url']?.toString(),
      posterUrl: json['poster_url']?.toString(),
      voteAverage: (json['vote_average'] as num?)?.toDouble() ?? 0.0,
      year: (json['year'] as num?)?.toInt() ?? 0,
      quality: json['quality']?.toString() ?? '',
      lang: json['lang']?.toString() ?? '',
      episodeCurrent: json['episode_current']?.toString() ?? '',
      addedAt: json['added_at'] != null
          ? DateTime.tryParse(json['added_at'].toString())
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'slug': slug,
      'title': title,
      'thumb_url': thumbUrl,
      'poster_url': posterUrl,
      'vote_average': voteAverage,
      'year': year,
      'quality': quality,
      'lang': lang,
      'episode_current': episodeCurrent,
      'added_at': addedAt?.toIso8601String(),
    };
  }

  factory WatchlistItemModel.fromMovie(Movie movie) {
    return WatchlistItemModel(
      slug: movie.slug,
      title: movie.displayTitle,
      thumbUrl: movie.thumbUrl,
      posterUrl: movie.posterUrl,
      voteAverage: movie.voteAverage,
      year: movie.year,
      quality: movie.quality,
      lang: movie.lang,
      episodeCurrent: movie.episodeCurrent,
      addedAt: DateTime.now(),
    );
  }

  WatchlistItem toEntity() {
    return WatchlistItem(
      slug: slug,
      title: title,
      thumbUrl: thumbUrl,
      posterUrl: posterUrl,
      voteAverage: voteAverage,
      year: year,
      quality: quality,
      lang: lang,
      episodeCurrent: episodeCurrent,
      addedAt: addedAt,
    );
  }
}
