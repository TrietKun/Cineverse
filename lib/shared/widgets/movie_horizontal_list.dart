import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'movie_card.dart';
import 'shimmer_loading.dart';

/// A horizontally scrollable list of [MovieCard] widgets with a section title
/// and an optional "See All" action.
///
/// Pass [isLoading] = `true` to render shimmer placeholders while data is
/// being fetched.
class MovieHorizontalList extends StatelessWidget {
  const MovieHorizontalList({
    super.key,
    required this.title,
    required this.movies,
    this.isLoading = false,
    this.onSeeAllTap,
    this.onMovieTap,
    this.cardWidth = 130,
    this.variant = MovieCardVariant.standard,
    this.padding = const EdgeInsets.symmetric(horizontal: 16),
  });

  /// Section heading displayed above the list.
  final String title;

  /// The movie data to display.
  final List<MovieSummary> movies;

  /// When `true`, shimmer placeholders are shown instead of actual cards.
  final bool isLoading;

  /// Called when the "See All" button is tapped.
  /// When `null` the button is hidden.
  final VoidCallback? onSeeAllTap;

  /// Called when a movie card is tapped, passing the movie [slug].
  final void Function(String slug)? onMovieTap;

  /// Width of each card in the list.
  final double cardWidth;

  /// Visual variant forwarded to each [MovieCard].
  final MovieCardVariant variant;

  /// Horizontal padding around the list.
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final bool showText = variant == MovieCardVariant.detailed;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section header
        Padding(
          padding: padding,
          child: Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: GoogleFonts.libreFranklin(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: isDark ? Colors.white : Colors.black87,
                    height: 1.3,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (onSeeAllTap != null && !isLoading)
                GestureDetector(
                  onTap: onSeeAllTap,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'See All',
                          style: GoogleFonts.libreFranklin(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: const Color(0xFFE50914),
                            height: 1.3,
                          ),
                        ),
                        const SizedBox(width: 2),
                        const Icon(
                          Icons.chevron_right_rounded,
                          size: 18,
                          color: Color(0xFFE50914),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 12),

        // Content
        if (isLoading)
          _buildShimmer(showText)
        else
          _buildList(showText),
      ],
    );
  }

  Widget _buildList(bool showText) {
    final double listHeight =
        showText ? cardWidth * 1.5 + 40 : cardWidth * 1.5;

    return SizedBox(
      height: listHeight,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: padding,
        itemCount: movies.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (_, index) {
          final movie = movies[index];
          return MovieCard(
            movie: movie,
            variant: variant,
            width: cardWidth,
            onTap: onMovieTap != null
                ? () => onMovieTap!(movie.slug)
                : null,
          );
        },
      ),
    );
  }

  Widget _buildShimmer(bool showText) {
    final double listHeight =
        showText ? cardWidth * 1.5 + 40 : cardWidth * 1.5;

    return SizedBox(
      height: listHeight,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const NeverScrollableScrollPhysics(),
        padding: padding,
        itemCount: 5,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (_, __) => MovieCardShimmer(
          width: cardWidth,
          showText: showText,
        ),
      ),
    );
  }
}
