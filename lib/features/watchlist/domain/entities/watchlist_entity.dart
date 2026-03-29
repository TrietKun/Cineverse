/// Domain entity representing a movie in the user's watchlist.
class WatchlistItem {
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

  const WatchlistItem({
    required this.slug,
    required this.title,
    this.thumbUrl,
    this.posterUrl,
    required this.voteAverage,
    this.year = 0,
    this.quality = '',
    this.lang = '',
    this.episodeCurrent = '',
    this.addedAt,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is WatchlistItem && other.slug == slug;
  }

  @override
  int get hashCode => slug.hashCode;
}
