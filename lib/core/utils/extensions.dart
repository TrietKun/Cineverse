import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

// =============================================================================
// BuildContext extensions
// =============================================================================

extension BuildContextExtensions on BuildContext {
  /// Shortcut for `Theme.of(context)`.
  ThemeData get theme => Theme.of(this);

  /// Shortcut for `Theme.of(context).colorScheme`.
  ColorScheme get colorScheme => Theme.of(this).colorScheme;

  /// Shortcut for `Theme.of(context).textTheme`.
  TextTheme get textTheme => Theme.of(this).textTheme;

  /// Shortcut for `MediaQuery.of(context)`.
  MediaQueryData get mediaQuery => MediaQuery.of(this);

  /// Shortcut for `MediaQuery.sizeOf(context)`.
  Size get screenSize => MediaQuery.sizeOf(this);

  /// Screen width.
  double get screenWidth => MediaQuery.sizeOf(this).width;

  /// Screen height.
  double get screenHeight => MediaQuery.sizeOf(this).height;

  /// Bottom padding (safe area).
  double get bottomPadding => MediaQuery.paddingOf(this).bottom;

  /// Top padding (safe area / status bar).
  double get topPadding => MediaQuery.paddingOf(this).top;

  /// Current brightness.
  Brightness get brightness => Theme.of(this).brightness;

  /// Whether the current theme is dark.
  bool get isDarkMode => Theme.of(this).brightness == Brightness.dark;

  /// Returns the appropriate [AppColorScheme] for the current brightness.
  AppColorScheme get appColors =>
      isDarkMode ? AppColors.dark : AppColors.light;

  /// Show a [SnackBar] with the given [message].
  void showSnackBar(String message, {Duration? duration}) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: duration ?? const Duration(seconds: 2),
      ),
    );
  }

  /// Show a [SnackBar] styled for errors.
  void showErrorSnackBar(String message) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppColors.error,
        duration: const Duration(seconds: 3),
      ),
    );
  }
}

// =============================================================================
// String extensions
// =============================================================================

extension StringExtensions on String {
  /// Capitalizes the first letter of the string.
  String get capitalize {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1)}';
  }

  /// Capitalizes the first letter of each word.
  String get titleCase {
    if (isEmpty) return this;
    return split(' ').map((word) => word.capitalize).join(' ');
  }

  /// Returns `null` if the string is empty, otherwise returns itself.
  String? get nullIfEmpty => isEmpty ? null : this;

  /// Truncates the string to [maxLength] and appends an ellipsis if needed.
  String truncate(int maxLength) {
    if (length <= maxLength) return this;
    return '${substring(0, maxLength)}...';
  }
}

// =============================================================================
// Nullable String extensions
// =============================================================================

extension NullableStringExtensions on String? {
  /// Returns `true` if the string is null or empty.
  bool get isNullOrEmpty => this == null || this!.isEmpty;

  /// Returns `true` if the string is not null and not empty.
  bool get isNotNullOrEmpty => !isNullOrEmpty;

  /// Returns the string or [fallback] if null/empty.
  String orDefault(String fallback) => isNullOrEmpty ? fallback : this!;
}

// =============================================================================
// Double extensions (ratings)
// =============================================================================

extension DoubleExtensions on double {
  /// Formats a TMDb rating (0-10) to one decimal place.
  /// Example: `7.856` -> `"7.9"`.
  String get ratingDisplay => toStringAsFixed(1);

  /// Converts a TMDb 0-10 rating to a 0-5 star scale.
  double get toFiveStarRating => (this / 2).clamp(0.0, 5.0);

  /// Returns a color representing the rating quality.
  ///
  /// - Green for >= 7.0
  /// - Orange for >= 4.0
  /// - Red for < 4.0
  Color get ratingColor {
    if (this >= 7.0) return AppColors.success;
    if (this >= 4.0) return AppColors.warning;
    return AppColors.error;
  }
}

// =============================================================================
// Int extensions
// =============================================================================

extension IntExtensions on int {
  /// Formats a large number with K/M suffix.
  /// Example: `1500` -> `"1.5K"`, `2300000` -> `"2.3M"`.
  String get compactDisplay {
    if (this >= 1000000) {
      return '${(this / 1000000).toStringAsFixed(1)}M';
    } else if (this >= 1000) {
      return '${(this / 1000).toStringAsFixed(1)}K';
    }
    return toString();
  }
}

// =============================================================================
// Duration extensions
// =============================================================================

extension DurationExtensions on Duration {
  /// Formats a Duration as `"Xh Ym"`.
  String get formattedRuntime {
    final hours = inHours;
    final minutes = inMinutes % 60;
    if (hours == 0) return '${minutes}m';
    if (minutes == 0) return '${hours}h';
    return '${hours}h ${minutes}m';
  }
}
