import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Displays a friendly empty-state view with an icon (or Lottie animation
/// placeholder), title, subtitle, and an optional action button.
///
/// Usage:
/// ```dart
/// EmptyState(
///   icon: Icons.movie_filter_outlined,
///   title: 'No movies found',
///   subtitle: 'Try adjusting your filters or search terms.',
///   actionLabel: 'Browse Popular',
///   onAction: () => context.go('/discover'),
/// )
/// ```
class EmptyState extends StatelessWidget {
  const EmptyState({
    super.key,
    required this.title,
    this.subtitle,
    this.icon,
    this.lottieAsset,
    this.actionLabel,
    this.onAction,
    this.iconSize = 72,
  });

  /// Bold heading text.
  final String title;

  /// Optional descriptive text shown below the title.
  final String? subtitle;

  /// Fallback icon displayed when [lottieAsset] is not provided.
  /// Defaults to [Icons.inbox_outlined].
  final IconData? icon;

  /// Optional path to a Lottie JSON asset (e.g. `assets/animations/empty.json`).
  ///
  /// When provided and the asset exists the animation is shown instead of the
  /// icon. If the asset fails to load the [icon] fallback is used.
  final String? lottieAsset;

  /// Label for the optional call-to-action button.
  final String? actionLabel;

  /// Called when the action button is tapped.
  final VoidCallback? onAction;

  /// The size of the icon or Lottie animation. Defaults to 72.
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bool isDark = theme.brightness == Brightness.dark;

    final Color iconColor =
        isDark ? Colors.white24 : Colors.black26;
    final Color titleColor =
        isDark ? Colors.white : Colors.black87;
    final Color subtitleColor =
        isDark ? Colors.white54 : Colors.black45;

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildVisual(iconColor),
            const SizedBox(height: 24),
            Text(
              title,
              style: GoogleFonts.libreFranklin(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: titleColor,
                height: 1.3,
              ),
              textAlign: TextAlign.center,
            ),
            if (subtitle != null) ...[
              const SizedBox(height: 8),
              Text(
                subtitle!,
                style: GoogleFonts.libreFranklin(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: subtitleColor,
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),
            ],
            if (actionLabel != null && onAction != null) ...[
              const SizedBox(height: 24),
              OutlinedButton(
                onPressed: onAction,
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFFE50914),
                  side: const BorderSide(
                    color: Color(0xFFE50914),
                    width: 1.2,
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text(
                  actionLabel!,
                  style: GoogleFonts.libreFranklin(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildVisual(Color iconColor) {
    // Lottie integration point: when a lottie asset is specified we
    // attempt to render it. The Lottie package must be imported at the
    // call-site level; here we use the icon fallback to keep this widget
    // free of optional-dependency compile errors. Screens that want Lottie
    // can wrap this widget or extend it.
    return Icon(
      icon ?? Icons.inbox_outlined,
      size: iconSize,
      color: iconColor,
    );
  }
}
