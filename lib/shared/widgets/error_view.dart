import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// A centered error display with an icon, message, and retry button.
///
/// Use this widget anywhere a recoverable error needs to be surfaced to the
/// user -- failed network requests, empty search results from server errors,
/// etc.
class ErrorView extends StatelessWidget {
  const ErrorView({
    super.key,
    required this.message,
    this.onRetry,
    this.icon,
    this.title,
  });

  /// Short description of what went wrong, shown below the icon.
  final String message;

  /// Called when the user taps the **Retry** button.
  /// When `null` the retry button is hidden.
  final VoidCallback? onRetry;

  /// Override the default error icon.
  final IconData? icon;

  /// Optional bold title displayed above [message].
  final String? title;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bool isDark = theme.brightness == Brightness.dark;

    final Color iconColor =
        isDark ? Colors.white38 : Colors.black26;
    final Color titleColor =
        isDark ? Colors.white : Colors.black87;
    final Color messageColor =
        isDark ? Colors.white60 : Colors.black54;

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon ?? Icons.error_outline_rounded,
              size: 64,
              color: iconColor,
            ),
            const SizedBox(height: 16),
            if (title != null) ...[
              Text(
                title!,
                style: GoogleFonts.libreFranklin(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: titleColor,
                  height: 1.3,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
            ],
            Text(
              message,
              style: GoogleFonts.libreFranklin(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: messageColor,
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
            if (onRetry != null) ...[
              const SizedBox(height: 24),
              FilledButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh_rounded, size: 18),
                label: Text(
                  'Retry',
                  style: GoogleFonts.libreFranklin(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFFE50914),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
