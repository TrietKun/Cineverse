import 'package:intl/intl.dart';

/// Utility class for formatting dates, runtimes, and relative timestamps.
class DateFormatter {
  DateFormatter._();

  // ---------------------------------------------------------------------------
  // Date formatting
  // ---------------------------------------------------------------------------

  /// Formats a date string (e.g. `"2024-07-15"`) to a human-readable form.
  ///
  /// Returns `"Jul 15, 2024"` by default, or the result of [pattern] if
  /// provided. Returns an empty string for null / unparseable input.
  static String formatReleaseDate(String? dateString, {String pattern = 'MMM d, yyyy'}) {
    if (dateString == null || dateString.isEmpty) return '';
    try {
      final date = DateTime.parse(dateString);
      return DateFormat(pattern).format(date);
    } catch (_) {
      return dateString;
    }
  }

  /// Returns only the year from a date string (e.g. `"2024"`).
  static String formatYear(String? dateString) {
    if (dateString == null || dateString.isEmpty) return '';
    try {
      final date = DateTime.parse(dateString);
      return date.year.toString();
    } catch (_) {
      return '';
    }
  }

  /// Formats a [DateTime] using the provided [pattern].
  static String formatDate(DateTime? date, {String pattern = 'MMM d, yyyy'}) {
    if (date == null) return '';
    return DateFormat(pattern).format(date);
  }

  // ---------------------------------------------------------------------------
  // Runtime formatting
  // ---------------------------------------------------------------------------

  /// Converts a runtime in **minutes** to a human-readable duration.
  ///
  /// Examples:
  /// - `135` -> `"2h 15m"`
  /// - `45`  -> `"45m"`
  /// - `0`   -> `""`
  static String formatRuntime(int? minutes) {
    if (minutes == null || minutes <= 0) return '';

    final hours = minutes ~/ 60;
    final remainingMinutes = minutes % 60;

    if (hours == 0) return '${remainingMinutes}m';
    if (remainingMinutes == 0) return '${hours}h';
    return '${hours}h ${remainingMinutes}m';
  }

  // ---------------------------------------------------------------------------
  // Time-ago formatting
  // ---------------------------------------------------------------------------

  /// Returns a human-readable relative time string such as
  /// `"just now"`, `"5 minutes ago"`, `"2 days ago"`, etc.
  static String timeAgo(DateTime? dateTime) {
    if (dateTime == null) return '';

    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.isNegative) {
      return _formatFuture(difference.abs());
    }

    if (difference.inSeconds < 60) {
      return 'just now';
    } else if (difference.inMinutes < 60) {
      final minutes = difference.inMinutes;
      return '$minutes ${_pluralize(minutes, 'minute')} ago';
    } else if (difference.inHours < 24) {
      final hours = difference.inHours;
      return '$hours ${_pluralize(hours, 'hour')} ago';
    } else if (difference.inDays < 7) {
      final days = difference.inDays;
      return '$days ${_pluralize(days, 'day')} ago';
    } else if (difference.inDays < 30) {
      final weeks = difference.inDays ~/ 7;
      return '$weeks ${_pluralize(weeks, 'week')} ago';
    } else if (difference.inDays < 365) {
      final months = difference.inDays ~/ 30;
      return '$months ${_pluralize(months, 'month')} ago';
    } else {
      final years = difference.inDays ~/ 365;
      return '$years ${_pluralize(years, 'year')} ago';
    }
  }

  /// Formats a future [Duration] as `"in X days"` etc.
  static String _formatFuture(Duration difference) {
    if (difference.inDays > 0) {
      return 'in ${difference.inDays} ${_pluralize(difference.inDays, 'day')}';
    } else if (difference.inHours > 0) {
      return 'in ${difference.inHours} ${_pluralize(difference.inHours, 'hour')}';
    } else if (difference.inMinutes > 0) {
      return 'in ${difference.inMinutes} ${_pluralize(difference.inMinutes, 'minute')}';
    }
    return 'just now';
  }

  /// Simple English pluralization helper.
  static String _pluralize(int count, String singular) {
    return count == 1 ? singular : '${singular}s';
  }

  // ---------------------------------------------------------------------------
  // Currency formatting
  // ---------------------------------------------------------------------------

  /// Formats a number as US currency (e.g. `150000000` -> `"$150,000,000"`).
  /// Returns `"-"` for null or zero values.
  static String formatCurrency(int? amount) {
    if (amount == null || amount == 0) return '-';
    final formatter = NumberFormat.currency(locale: 'en_US', symbol: '\$', decimalDigits: 0);
    return formatter.format(amount);
  }
}
