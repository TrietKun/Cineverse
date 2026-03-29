/// Represents a movie in the domain layer.
///
/// Uses [slug] as the primary identifier (OPhim uses string slugs, not IDs).
class Movie {
  final String slug;
  final String name;
  final String originName;
  final String? thumbUrl;
  final String? posterUrl;
  final int year;
  final String type;
  final String quality;
  final String lang;
  final String episodeCurrent;
  final double voteAverage;
  final List<Category> categories;
  final List<Country> countries;
  final String? modifiedTime;

  const Movie({
    required this.slug,
    required this.name,
    this.originName = '',
    this.thumbUrl,
    this.posterUrl,
    this.year = 0,
    this.type = 'single',
    this.quality = '',
    this.lang = '',
    this.episodeCurrent = '',
    this.voteAverage = 0.0,
    this.categories = const [],
    this.countries = const [],
    this.modifiedTime,
  });

  /// Display title: prefer Vietnamese name, fallback to origin name.
  String get displayTitle => name.isNotEmpty ? name : originName;

  /// Release year as string.
  String get releaseYear => year > 0 ? year.toString() : '';

  /// Human-readable type label.
  String get typeLabel {
    switch (type) {
      case 'single':
        return 'Phim lẻ';
      case 'series':
        return 'Phim bộ';
      case 'hoathinh':
        return 'Hoạt hình';
      case 'tvshows':
        return 'TV Shows';
      default:
        return type;
    }
  }
}

/// Represents a movie genre/category.
class Category {
  final String id;
  final String name;
  final String slug;

  const Category({
    required this.id,
    required this.name,
    required this.slug,
  });
}

/// Represents a country.
class Country {
  final String id;
  final String name;
  final String slug;

  const Country({
    required this.id,
    required this.name,
    required this.slug,
  });
}

/// Wraps a paginated list of movies returned from the API.
class MovieListResult {
  final List<Movie> movies;
  final int page;
  final int totalPages;
  final int totalItems;
  final String? cdnImageUrl;

  const MovieListResult({
    required this.movies,
    required this.page,
    required this.totalPages,
    this.totalItems = 0,
    this.cdnImageUrl,
  });
}
