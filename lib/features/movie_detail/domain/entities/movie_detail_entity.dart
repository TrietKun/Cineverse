import 'package:cineverse/features/home/domain/entities/movie_entity.dart';

/// Full movie detail entity for the domain layer.
class MovieDetail {
  final String slug;
  final String name;
  final String originName;
  final String content;
  final String type;
  final String status;
  final int year;
  final String time;
  final String episodeCurrent;
  final String episodeTotal;
  final String quality;
  final String lang;
  final String? thumbUrl;
  final String? posterUrl;
  final String? trailerUrl;
  final double voteAverage;
  final int voteCount;
  final List<String> actors;
  final List<String> directors;
  final List<Category> categories;
  final List<Country> countries;
  final List<Episode> episodes;
  final String? createdTime;
  final String? modifiedTime;

  const MovieDetail({
    required this.slug,
    required this.name,
    this.originName = '',
    this.content = '',
    this.type = 'single',
    this.status = '',
    this.year = 0,
    this.time = '',
    this.episodeCurrent = '',
    this.episodeTotal = '',
    this.quality = '',
    this.lang = '',
    this.thumbUrl,
    this.posterUrl,
    this.trailerUrl,
    this.voteAverage = 0.0,
    this.voteCount = 0,
    this.actors = const [],
    this.directors = const [],
    this.categories = const [],
    this.countries = const [],
    this.episodes = const [],
    this.createdTime,
    this.modifiedTime,
  });

  /// Display title: prefer Vietnamese name, fallback to origin name.
  String get displayTitle => name.isNotEmpty ? name : originName;

  /// Release year as string.
  String get releaseYear => year > 0 ? year.toString() : '';

  /// Human-readable status label.
  String get statusLabel {
    switch (status) {
      case 'completed':
        return 'Hoàn thành';
      case 'ongoing':
        return 'Đang chiếu';
      case 'trailer':
        return 'Sắp chiếu';
      default:
        return status;
    }
  }

  /// Whether the movie has streaming episodes available.
  bool get hasEpisodes =>
      episodes.isNotEmpty &&
      episodes.any((e) => e.serverData.isNotEmpty);

  /// Whether there is a YouTube trailer available.
  bool get hasTrailer =>
      trailerUrl != null && trailerUrl!.isNotEmpty;

  /// Cleaned content (strip HTML tags for display).
  String get cleanContent {
    return content
        .replaceAll(RegExp(r'<[^>]*>'), '')
        .replaceAll('&nbsp;', ' ')
        .replaceAll('&amp;', '&')
        .trim();
  }
}

/// A server with episode data for a movie.
class Episode {
  final String serverName;
  final List<EpisodeData> serverData;

  const Episode({
    required this.serverName,
    this.serverData = const [],
  });
}

/// A single episode's streaming data.
class EpisodeData {
  final String name;
  final String slug;
  final String? filename;
  final String? linkEmbed;
  final String? linkM3u8;

  const EpisodeData({
    required this.name,
    required this.slug,
    this.filename,
    this.linkEmbed,
    this.linkM3u8,
  });
}
