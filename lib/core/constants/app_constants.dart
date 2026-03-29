/// Central constants for the CineVerse application.
///
/// All OPhim API configuration, image sizing, and cache duration
/// values are defined here for consistency across the app.
class AppConstants {
  AppConstants._();

  // ---------------------------------------------------------------------------
  // OPhim API
  // ---------------------------------------------------------------------------

  /// Base URL for all OPhim REST API calls.
  static const String ophimBaseUrl = 'https://ophim1.com/v1/api';

  /// Default CDN base URL for images (overridden by API response's APP_DOMAIN_CDN_IMAGE).
  static const String defaultCdnImageUrl = 'https://img.ophim.live';

  // ---------------------------------------------------------------------------
  // OPhim list type slugs
  // ---------------------------------------------------------------------------

  static const String listNewlyUpdated = 'phim-moi-cap-nhat';
  static const String listSingleMovies = 'phim-le';
  static const String listTvSeries = 'phim-bo';
  static const String listAnimation = 'hoat-hinh';
  static const String listTvShows = 'tv-shows';
  static const String listUpcoming = 'phim-sap-chieu';

  // ---------------------------------------------------------------------------
  // Cache durations
  // ---------------------------------------------------------------------------

  /// Duration to cache list-type responses (trending, popular, etc.).
  static const Duration listCacheDuration = Duration(minutes: 30);

  /// Duration to cache detail-type responses (movie detail, person detail).
  static const Duration detailCacheDuration = Duration(hours: 24);

  /// Duration to cache configuration / genre responses.
  static const Duration configCacheDuration = Duration(days: 7);

  // ---------------------------------------------------------------------------
  // Pagination
  // ---------------------------------------------------------------------------

  /// Default page size returned by OPhim.
  static const int defaultPageSize = 24;

  // ---------------------------------------------------------------------------
  // Timeouts
  // ---------------------------------------------------------------------------

  /// Connection timeout for HTTP requests.
  static const Duration connectTimeout = Duration(seconds: 15);

  /// Receive timeout for HTTP requests.
  static const Duration receiveTimeout = Duration(seconds: 15);

  /// Send timeout for HTTP requests.
  static const Duration sendTimeout = Duration(seconds: 15);

  // ---------------------------------------------------------------------------
  // Hive box names
  // ---------------------------------------------------------------------------

  static const String authBox = 'auth';
  static const String watchlistBox = 'watchlist';
  static const String cacheBox = 'cache';
  static const String settingsBox = 'settings';

  // ---------------------------------------------------------------------------
  // Settings keys
  // ---------------------------------------------------------------------------

  static const String themeModeSetting = 'theme_mode';
  static const String languageSetting = 'language';

  // ---------------------------------------------------------------------------
  // Retry
  // ---------------------------------------------------------------------------

  /// Maximum number of retry attempts for failed network requests.
  static const int maxRetryAttempts = 3;

  /// Delay between retry attempts.
  static const Duration retryDelay = Duration(seconds: 1);
}
