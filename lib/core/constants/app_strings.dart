/// Hard-coded, non-localizable string constants used across the app.
///
/// For user-facing translatable text, use `AppLocalizations` (ARB files).
/// This class holds identifiers, format keys, and branding strings that
/// do not change between locales.
class AppStrings {
  AppStrings._();

  // ---------------------------------------------------------------------------
  // Branding
  // ---------------------------------------------------------------------------

  static const String appName = 'CineVerse';
  static const String appTagline = 'Your universe of movies';

  // ---------------------------------------------------------------------------
  // Navigation labels
  // ---------------------------------------------------------------------------

  static const String home = 'Home';
  static const String discover = 'Discover';
  static const String search = 'Search';
  static const String watchlist = 'Watchlist';
  static const String settings = 'Settings';

  // ---------------------------------------------------------------------------
  // Section headers
  // ---------------------------------------------------------------------------

  static const String trending = 'Trending';
  static const String nowPlaying = 'Now Playing';
  static const String popular = 'Popular';
  static const String topRated = 'Top Rated';
  static const String upcoming = 'Upcoming';
  static const String similar = 'Similar Movies';
  static const String recommended = 'Recommended';
  static const String cast = 'Cast';
  static const String crew = 'Crew';
  static const String reviews = 'Reviews';
  static const String trailers = 'Trailers';
  static const String photos = 'Photos';
  static const String seeAll = 'See All';
  static const String knownFor = 'Known For';
  static const String biography = 'Biography';
  static const String filmography = 'Filmography';

  // ---------------------------------------------------------------------------
  // Movie detail labels
  // ---------------------------------------------------------------------------

  static const String overview = 'Overview';
  static const String releaseDate = 'Release Date';
  static const String runtime = 'Runtime';
  static const String budget = 'Budget';
  static const String revenue = 'Revenue';
  static const String genres = 'Genres';
  static const String status = 'Status';
  static const String originalLanguage = 'Original Language';
  static const String productionCompanies = 'Production Companies';
  static const String director = 'Director';
  static const String rating = 'Rating';
  static const String voteCount = 'votes';

  // ---------------------------------------------------------------------------
  // Actions
  // ---------------------------------------------------------------------------

  static const String addToWatchlist = 'Add to Watchlist';
  static const String removeFromWatchlist = 'Remove from Watchlist';
  static const String share = 'Share';
  static const String playTrailer = 'Play Trailer';
  static const String retry = 'Retry';
  static const String cancel = 'Cancel';
  static const String ok = 'OK';
  static const String save = 'Save';
  static const String apply = 'Apply';
  static const String reset = 'Reset';
  static const String clearAll = 'Clear All';
  static const String login = 'Login';
  static const String logout = 'Logout';
  static const String signUp = 'Sign Up';
  static const String continueAsGuest = 'Continue as Guest';

  // ---------------------------------------------------------------------------
  // Search
  // ---------------------------------------------------------------------------

  static const String searchHint = 'Search movies, people...';
  static const String recentSearches = 'Recent Searches';
  static const String noResults = 'No results found';
  static const String searchPrompt = 'Search for your favorite movies';

  // ---------------------------------------------------------------------------
  // Empty / Error states
  // ---------------------------------------------------------------------------

  static const String emptyWatchlist = 'Your watchlist is empty';
  static const String emptyWatchlistMessage =
      'Start adding movies to keep track of what you want to watch.';
  static const String errorGeneric = 'Something went wrong';
  static const String errorNetwork = 'No internet connection';
  static const String errorServer = 'Server error. Please try again later.';
  static const String errorTimeout = 'Request timed out. Please try again.';
  static const String errorNotFound = 'Content not found';
  static const String errorUnauthorized = 'Session expired. Please login again.';

  // ---------------------------------------------------------------------------
  // Settings
  // ---------------------------------------------------------------------------

  static const String appearance = 'Appearance';
  static const String darkMode = 'Dark Mode';
  static const String lightMode = 'Light Mode';
  static const String systemMode = 'System';
  static const String language = 'Language';
  static const String english = 'English';
  static const String vietnamese = 'Vietnamese';
  static const String about = 'About';
  static const String version = 'Version';
  static const String privacyPolicy = 'Privacy Policy';
  static const String termsOfService = 'Terms of Service';
  static const String licenses = 'Licenses';
  static const String rateApp = 'Rate App';
  static const String contactUs = 'Contact Us';
  static const String notifications = 'Notifications';
  static const String cache = 'Cache';
  static const String clearCache = 'Clear Cache';
  static const String cacheCleared = 'Cache cleared successfully';

  // ---------------------------------------------------------------------------
  // Filter / Sort
  // ---------------------------------------------------------------------------

  static const String filter = 'Filter';
  static const String sortBy = 'Sort By';
  static const String popularityDesc = 'Popularity (High to Low)';
  static const String popularityAsc = 'Popularity (Low to High)';
  static const String ratingDesc = 'Rating (High to Low)';
  static const String ratingAsc = 'Rating (Low to High)';
  static const String releaseDateDesc = 'Release Date (Newest)';
  static const String releaseDateAsc = 'Release Date (Oldest)';
  static const String year = 'Year';
  static const String genre = 'Genre';

  // ---------------------------------------------------------------------------
  // Misc
  // ---------------------------------------------------------------------------

  static const String poweredByTmdb = 'Powered by TMDb';
  static const String noOverview = 'No overview available.';
  static const String noBiography = 'No biography available.';
  static const String loading = 'Loading...';
  static const String minutes = 'min';
  static const String hours = 'h';
}
