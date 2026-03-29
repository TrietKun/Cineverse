import 'package:cineverse/features/home/data/models/movie_model.dart';
import 'package:cineverse/features/movie_detail/domain/entities/movie_detail_entity.dart';

// ---------------------------------------------------------------------------
// OPhim Movie Detail Response
// ---------------------------------------------------------------------------

class OPhimDetailResponse {
  final String status;
  final OPhimDetailItem item;
  final String? cdnImageUrl;

  const OPhimDetailResponse({
    required this.status,
    required this.item,
    this.cdnImageUrl,
  });

  factory OPhimDetailResponse.fromJson(Map<String, dynamic> json) {
    final data = json['data'] as Map<String, dynamic>? ?? json;
    return OPhimDetailResponse(
      status: json['status']?.toString() ?? '',
      item: OPhimDetailItem.fromJson(
        data['item'] as Map<String, dynamic>? ?? {},
      ),
      cdnImageUrl: data['APP_DOMAIN_CDN_IMAGE']?.toString(),
    );
  }

  MovieDetail toEntity() {
    return item.toEntity(cdnImageUrl: cdnImageUrl);
  }
}

// ---------------------------------------------------------------------------
// Detail Item (full movie info + episodes)
// ---------------------------------------------------------------------------

class OPhimDetailItem {
  final String id;
  final String name;
  final String slug;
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
  final String thumbUrl;
  final String posterUrl;
  final String? trailerUrl;
  final bool subDocquyen;
  final bool chieurap;
  final List<String> actors;
  final List<String> directors;
  final List<OPhimCategory> categories;
  final List<OPhimCountry> countries;
  final OPhimTmdb? tmdb;
  final OPhimImdb? imdb;
  final List<OPhimEpisode> episodes;
  final String? createdTime;
  final String? modifiedTime;

  const OPhimDetailItem({
    required this.id,
    required this.name,
    required this.slug,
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
    this.thumbUrl = '',
    this.posterUrl = '',
    this.trailerUrl,
    this.subDocquyen = false,
    this.chieurap = false,
    this.actors = const [],
    this.directors = const [],
    this.categories = const [],
    this.countries = const [],
    this.tmdb,
    this.imdb,
    this.episodes = const [],
    this.createdTime,
    this.modifiedTime,
  });

  factory OPhimDetailItem.fromJson(Map<String, dynamic> json) {
    return OPhimDetailItem(
      id: json['_id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      slug: json['slug']?.toString() ?? '',
      originName: json['origin_name']?.toString() ?? '',
      content: json['content']?.toString() ?? '',
      type: json['type']?.toString() ?? 'single',
      status: json['status']?.toString() ?? '',
      year: (json['year'] as num?)?.toInt() ?? 0,
      time: json['time']?.toString() ?? '',
      episodeCurrent: json['episode_current']?.toString() ?? '',
      episodeTotal: json['episode_total']?.toString() ?? '',
      quality: json['quality']?.toString() ?? '',
      lang: json['lang']?.toString() ?? '',
      thumbUrl: json['thumb_url']?.toString() ?? '',
      posterUrl: json['poster_url']?.toString() ?? '',
      trailerUrl: json['trailer_url']?.toString(),
      subDocquyen: json['sub_docquyen'] == true,
      chieurap: json['chieurap'] == true,
      actors: _parseStringList(json['actor']),
      directors: _parseStringList(json['director']),
      categories: _parseList(json['category'], OPhimCategory.fromJson),
      countries: _parseList(json['country'], OPhimCountry.fromJson),
      tmdb: json['tmdb'] != null
          ? OPhimTmdb.fromJson(json['tmdb'] as Map<String, dynamic>)
          : null,
      imdb: json['imdb'] != null
          ? OPhimImdb.fromJson(json['imdb'] as Map<String, dynamic>)
          : null,
      episodes: _parseList(json['episodes'], OPhimEpisode.fromJson),
      createdTime:
          (json['created'] as Map<String, dynamic>?)?['time']?.toString(),
      modifiedTime:
          (json['modified'] as Map<String, dynamic>?)?['time']?.toString(),
    );
  }

  MovieDetail toEntity({String? cdnImageUrl}) {
    final cdn = cdnImageUrl ?? 'https://img.ophim.live';
    return MovieDetail(
      slug: slug,
      name: name,
      originName: originName,
      content: content,
      type: type,
      status: status,
      year: year,
      time: time,
      episodeCurrent: episodeCurrent,
      episodeTotal: episodeTotal,
      quality: quality,
      lang: lang,
      thumbUrl: _buildUrl(thumbUrl, cdn),
      posterUrl: _buildUrl(posterUrl, cdn),
      trailerUrl: trailerUrl,
      voteAverage: tmdb?.voteAverage ?? imdb?.voteAverage ?? 0.0,
      voteCount: tmdb?.voteCount ?? imdb?.voteCount ?? 0,
      actors: actors,
      directors: directors,
      categories: categories.map((c) => c.toEntity()).toList(),
      countries: countries.map((c) => c.toEntity()).toList(),
      episodes: episodes.map((e) => e.toEntity()).toList(),
      createdTime: createdTime,
      modifiedTime: modifiedTime,
    );
  }

  static String? _buildUrl(String path, String cdn) {
    if (path.isEmpty) return null;
    if (path.startsWith('http')) return path;
    return '$cdn/uploads/movies/$path';
  }

  static List<String> _parseStringList(dynamic json) {
    if (json is! List) return [];
    return json.map((e) => e.toString()).where((s) => s.isNotEmpty).toList();
  }

  static List<T> _parseList<T>(
    dynamic json,
    T Function(Map<String, dynamic>) fromJson,
  ) {
    if (json is! List) return [];
    return json.whereType<Map<String, dynamic>>().map(fromJson).toList();
  }
}

// ---------------------------------------------------------------------------
// Episode
// ---------------------------------------------------------------------------

class OPhimEpisode {
  final String serverName;
  final List<OPhimEpisodeData> serverData;

  const OPhimEpisode({
    required this.serverName,
    this.serverData = const [],
  });

  factory OPhimEpisode.fromJson(Map<String, dynamic> json) {
    final dataList = json['server_data'] as List<dynamic>? ?? [];
    return OPhimEpisode(
      serverName: json['server_name']?.toString() ?? '',
      serverData: dataList
          .whereType<Map<String, dynamic>>()
          .map(OPhimEpisodeData.fromJson)
          .toList(),
    );
  }

  Episode toEntity() {
    return Episode(
      serverName: serverName,
      serverData: serverData.map((d) => d.toEntity()).toList(),
    );
  }
}

class OPhimEpisodeData {
  final String name;
  final String slug;
  final String? filename;
  final String? linkEmbed;
  final String? linkM3u8;

  const OPhimEpisodeData({
    required this.name,
    required this.slug,
    this.filename,
    this.linkEmbed,
    this.linkM3u8,
  });

  factory OPhimEpisodeData.fromJson(Map<String, dynamic> json) {
    return OPhimEpisodeData(
      name: json['name']?.toString() ?? '',
      slug: json['slug']?.toString() ?? '',
      filename: json['filename']?.toString(),
      linkEmbed: json['link_embed']?.toString(),
      linkM3u8: json['link_m3u8']?.toString(),
    );
  }

  EpisodeData toEntity() {
    return EpisodeData(
      name: name,
      slug: slug,
      filename: filename,
      linkEmbed: linkEmbed,
      linkM3u8: linkM3u8,
    );
  }
}
