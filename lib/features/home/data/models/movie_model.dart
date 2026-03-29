import '../../domain/entities/movie_entity.dart';

// ---------------------------------------------------------------------------
// OPhim Movie Response (paginated list wrapper)
// ---------------------------------------------------------------------------

class OPhimListResponse {
  final String status;
  final List<OPhimMovieItem> items;
  final OPhimPagination pagination;
  final String? cdnImageUrl;
  final String? titlePage;

  const OPhimListResponse({
    required this.status,
    required this.items,
    required this.pagination,
    this.cdnImageUrl,
    this.titlePage,
  });

  factory OPhimListResponse.fromJson(Map<String, dynamic> json) {
    final data = json['data'] as Map<String, dynamic>? ?? json;
    final itemsList = (data['items'] as List<dynamic>?) ?? [];
    final params = data['params'] as Map<String, dynamic>?;
    final paginationJson =
        params?['pagination'] as Map<String, dynamic>? ?? {};

    return OPhimListResponse(
      status: json['status']?.toString() ?? '',
      items: itemsList
          .map((e) => OPhimMovieItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      pagination: OPhimPagination.fromJson(paginationJson),
      cdnImageUrl: data['APP_DOMAIN_CDN_IMAGE']?.toString(),
      titlePage: data['titlePage']?.toString(),
    );
  }

  MovieListResult toEntity() {
    return MovieListResult(
      movies: items.map((m) => m.toEntity(cdnImageUrl: cdnImageUrl)).toList(),
      page: pagination.currentPage,
      totalPages: pagination.totalPages,
      totalItems: pagination.totalItems,
      cdnImageUrl: cdnImageUrl,
    );
  }
}

// ---------------------------------------------------------------------------
// Pagination
// ---------------------------------------------------------------------------

class OPhimPagination {
  final int totalItems;
  final int totalItemsPerPage;
  final int currentPage;
  final int totalPages;

  const OPhimPagination({
    this.totalItems = 0,
    this.totalItemsPerPage = 24,
    this.currentPage = 1,
    this.totalPages = 1,
  });

  factory OPhimPagination.fromJson(Map<String, dynamic> json) {
    return OPhimPagination(
      totalItems: (json['totalItems'] as num?)?.toInt() ?? 0,
      totalItemsPerPage: (json['totalItemsPerPage'] as num?)?.toInt() ?? 24,
      currentPage: (json['currentPage'] as num?)?.toInt() ?? 1,
      totalPages: (json['totalPages'] as num?)?.toInt() ?? 1,
    );
  }
}

// ---------------------------------------------------------------------------
// Movie Item
// ---------------------------------------------------------------------------

class OPhimMovieItem {
  final String id;
  final String name;
  final String slug;
  final String originName;
  final String type;
  final String thumbUrl;
  final String posterUrl;
  final int year;
  final String time;
  final String episodeCurrent;
  final String quality;
  final String lang;
  final bool subDocquyen;
  final bool chieurap;
  final List<OPhimCategory> categories;
  final List<OPhimCountry> countries;
  final OPhimTmdb? tmdb;
  final OPhimImdb? imdb;
  final String? modifiedTime;

  const OPhimMovieItem({
    required this.id,
    required this.name,
    required this.slug,
    this.originName = '',
    this.type = 'single',
    this.thumbUrl = '',
    this.posterUrl = '',
    this.year = 0,
    this.time = '',
    this.episodeCurrent = '',
    this.quality = '',
    this.lang = '',
    this.subDocquyen = false,
    this.chieurap = false,
    this.categories = const [],
    this.countries = const [],
    this.tmdb,
    this.imdb,
    this.modifiedTime,
  });

  factory OPhimMovieItem.fromJson(Map<String, dynamic> json) {
    return OPhimMovieItem(
      id: json['_id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      slug: json['slug']?.toString() ?? '',
      originName: json['origin_name']?.toString() ?? '',
      type: json['type']?.toString() ?? 'single',
      thumbUrl: json['thumb_url']?.toString() ?? '',
      posterUrl: json['poster_url']?.toString() ?? '',
      year: (json['year'] as num?)?.toInt() ?? 0,
      time: json['time']?.toString() ?? '',
      episodeCurrent: json['episode_current']?.toString() ?? '',
      quality: json['quality']?.toString() ?? '',
      lang: json['lang']?.toString() ?? '',
      subDocquyen: json['sub_docquyen'] == true,
      chieurap: json['chieurap'] == true,
      categories: _parseList(json['category'], OPhimCategory.fromJson),
      countries: _parseList(json['country'], OPhimCountry.fromJson),
      tmdb: json['tmdb'] != null
          ? OPhimTmdb.fromJson(json['tmdb'] as Map<String, dynamic>)
          : null,
      imdb: json['imdb'] != null
          ? OPhimImdb.fromJson(json['imdb'] as Map<String, dynamic>)
          : null,
      modifiedTime: (json['modified'] as Map<String, dynamic>?)?['time']
          ?.toString(),
    );
  }

  Movie toEntity({String? cdnImageUrl}) {
    final cdn = cdnImageUrl ?? 'https://img.ophim.live';
    return Movie(
      slug: slug,
      name: name,
      originName: originName,
      thumbUrl: _buildUrl(thumbUrl, cdn),
      posterUrl: _buildUrl(posterUrl, cdn),
      year: year,
      type: type,
      quality: quality,
      lang: lang,
      episodeCurrent: episodeCurrent,
      voteAverage: tmdb?.voteAverage ?? imdb?.voteAverage ?? 0.0,
      categories: categories.map((c) => c.toEntity()).toList(),
      countries: countries.map((c) => c.toEntity()).toList(),
      modifiedTime: modifiedTime,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
      'slug': slug,
      'origin_name': originName,
      'type': type,
      'thumb_url': thumbUrl,
      'poster_url': posterUrl,
      'year': year,
      'time': time,
      'episode_current': episodeCurrent,
      'quality': quality,
      'lang': lang,
      'sub_docquyen': subDocquyen,
      'chieurap': chieurap,
      'category': categories.map((c) => c.toJson()).toList(),
      'country': countries.map((c) => c.toJson()).toList(),
      if (tmdb != null) 'tmdb': tmdb!.toJson(),
      if (imdb != null) 'imdb': imdb!.toJson(),
      if (modifiedTime != null) 'modified': {'time': modifiedTime},
    };
  }

  static String? _buildUrl(String path, String cdn) {
    if (path.isEmpty) return null;
    if (path.startsWith('http')) return path;
    // OPhim CDN pattern: {APP_DOMAIN_CDN_IMAGE}/uploads/movies/{filename}
    return '$cdn/uploads/movies/$path';
  }

  static List<T> _parseList<T>(
    dynamic json,
    T Function(Map<String, dynamic>) fromJson,
  ) {
    if (json is! List) return [];
    return json
        .whereType<Map<String, dynamic>>()
        .map(fromJson)
        .toList();
  }
}

// ---------------------------------------------------------------------------
// Category
// ---------------------------------------------------------------------------

class OPhimCategory {
  final String id;
  final String name;
  final String slug;

  const OPhimCategory({
    required this.id,
    required this.name,
    required this.slug,
  });

  factory OPhimCategory.fromJson(Map<String, dynamic> json) {
    return OPhimCategory(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      slug: json['slug']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() => {'id': id, 'name': name, 'slug': slug};

  Category toEntity() => Category(id: id, name: name, slug: slug);
}

// ---------------------------------------------------------------------------
// Country
// ---------------------------------------------------------------------------

class OPhimCountry {
  final String id;
  final String name;
  final String slug;

  const OPhimCountry({
    required this.id,
    required this.name,
    required this.slug,
  });

  factory OPhimCountry.fromJson(Map<String, dynamic> json) {
    return OPhimCountry(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      slug: json['slug']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() => {'id': id, 'name': name, 'slug': slug};

  Country toEntity() => Country(id: id, name: name, slug: slug);
}

// ---------------------------------------------------------------------------
// TMDb info (embedded in OPhim response)
// ---------------------------------------------------------------------------

class OPhimTmdb {
  final String type;
  final String id;
  final int season;
  final double voteAverage;
  final int voteCount;

  const OPhimTmdb({
    this.type = '',
    this.id = '',
    this.season = 0,
    this.voteAverage = 0.0,
    this.voteCount = 0,
  });

  factory OPhimTmdb.fromJson(Map<String, dynamic> json) {
    return OPhimTmdb(
      type: json['type']?.toString() ?? '',
      id: json['id']?.toString() ?? '',
      season: (json['season'] as num?)?.toInt() ?? 0,
      voteAverage: (json['vote_average'] as num?)?.toDouble() ?? 0.0,
      voteCount: (json['vote_count'] as num?)?.toInt() ?? 0,
    );
  }

  Map<String, dynamic> toJson() => {
        'type': type,
        'id': id,
        'season': season,
        'vote_average': voteAverage,
        'vote_count': voteCount,
      };
}

// ---------------------------------------------------------------------------
// IMDb info
// ---------------------------------------------------------------------------

class OPhimImdb {
  final String id;
  final double voteAverage;
  final int voteCount;

  const OPhimImdb({
    this.id = '',
    this.voteAverage = 0.0,
    this.voteCount = 0,
  });

  factory OPhimImdb.fromJson(Map<String, dynamic> json) {
    return OPhimImdb(
      id: json['id']?.toString() ?? '',
      voteAverage: (json['vote_average'] as num?)?.toDouble() ?? 0.0,
      voteCount: (json['vote_count'] as num?)?.toInt() ?? 0,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'vote_average': voteAverage,
        'vote_count': voteCount,
      };
}

// ---------------------------------------------------------------------------
// Genre List Response (from /the-loai or /quoc-gia)
// ---------------------------------------------------------------------------

class OPhimCategoryListResponse {
  final String status;
  final List<OPhimCategory> items;

  const OPhimCategoryListResponse({
    required this.status,
    required this.items,
  });

  factory OPhimCategoryListResponse.fromJson(Map<String, dynamic> json) {
    final itemsList = (json['data']?['items'] as List<dynamic>?) ??
        (json['items'] as List<dynamic>?) ??
        [];
    return OPhimCategoryListResponse(
      status: json['status']?.toString() ?? '',
      items: itemsList
          .map((e) => OPhimCategory.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  List<Category> toEntities() {
    return items.map((c) => c.toEntity()).toList();
  }
}

class OPhimCountryListResponse {
  final String status;
  final List<OPhimCountry> items;

  const OPhimCountryListResponse({
    required this.status,
    required this.items,
  });

  factory OPhimCountryListResponse.fromJson(Map<String, dynamic> json) {
    final itemsList = (json['data']?['items'] as List<dynamic>?) ??
        (json['items'] as List<dynamic>?) ??
        [];
    return OPhimCountryListResponse(
      status: json['status']?.toString() ?? '',
      items: itemsList
          .map((e) => OPhimCountry.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  List<Country> toEntities() {
    return items.map((c) => c.toEntity()).toList();
  }
}
