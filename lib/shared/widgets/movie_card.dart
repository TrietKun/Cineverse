import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'cached_image.dart';
import 'rating_badge.dart';

// ---------------------------------------------------------------------------
// Lightweight data class so this widget does not depend on feature modules.
// ---------------------------------------------------------------------------

/// Minimal movie information needed by shared UI widgets.
class MovieSummary {
  const MovieSummary({
    required this.slug,
    this.title,
    this.thumbUrl,
    this.posterUrl,
    this.voteAverage,
    this.year,
    this.quality,
    this.lang,
    this.episodeCurrent,
  });

  final String slug;
  final String? title;
  final String? thumbUrl;
  final String? posterUrl;
  final double? voteAverage;
  final int? year;
  final String? quality;
  final String? lang;
  final String? episodeCurrent;

  /// Extracts the four-digit year, or returns `null`.
  String? get releaseYear {
    if (year == null || year! <= 0) return null;
    return year.toString();
  }
}

// ---------------------------------------------------------------------------
// Movie card variants
// ---------------------------------------------------------------------------

enum MovieCardVariant {
  standard,
  detailed,
}

// ---------------------------------------------------------------------------
// MovieCard widget
// ---------------------------------------------------------------------------

class MovieCard extends StatelessWidget {
  const MovieCard({
    super.key,
    required this.movie,
    this.variant = MovieCardVariant.standard,
    this.width = 130,
    this.onTap,
  });

  final MovieSummary movie;
  final MovieCardVariant variant;
  final double width;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final double posterHeight = width * 1.5;
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: width,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            _PosterSection(
              movie: movie,
              width: width,
              height: posterHeight,
            ),
            if (variant == MovieCardVariant.detailed) ...[
              const SizedBox(height: 8),
              _TextSection(
                movie: movie,
                width: width,
                isDark: isDark,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Internal widgets
// ---------------------------------------------------------------------------

class _PosterSection extends StatelessWidget {
  const _PosterSection({
    required this.movie,
    required this.width,
    required this.height,
  });

  final MovieSummary movie;
  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Hero(
      tag: 'movie_poster_${movie.slug}',
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: CachedImage(
              path: movie.thumbUrl ?? movie.posterUrl,
              imageType: ImageType.poster,
              width: width,
              height: height,
              fit: BoxFit.cover,
            ),
          ),
          // Rating badge overlay
          if (movie.voteAverage != null && movie.voteAverage! > 0)
            Positioned(
              top: 6,
              left: 6,
              child: RatingBadge(
                rating: movie.voteAverage!,
                size: RatingBadgeSize.small,
              ),
            ),
          // Quality badge
          if (movie.quality != null && movie.quality!.isNotEmpty)
            Positioned(
              top: 6,
              right: 6,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 6,
                  vertical: 2,
                ),
                decoration: BoxDecoration(
                  color: Colors.black87,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  movie.quality!,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          // Episode info badge
          if (movie.episodeCurrent != null &&
              movie.episodeCurrent!.isNotEmpty)
            Positioned(
              bottom: 6,
              left: 6,
              right: 6,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 6,
                  vertical: 2,
                ),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.7),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  movie.episodeCurrent!,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 9,
                    fontWeight: FontWeight.w500,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _TextSection extends StatelessWidget {
  const _TextSection({
    required this.movie,
    required this.width,
    required this.isDark,
  });

  final MovieSummary movie;
  final double width;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            movie.title ?? '',
            style: GoogleFonts.libreFranklin(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: isDark ? Colors.white : Colors.black87,
              height: 1.3,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 2),
          Row(
            children: [
              if (movie.releaseYear != null)
                Text(
                  movie.releaseYear!,
                  style: GoogleFonts.libreFranklin(
                    fontSize: 11,
                    fontWeight: FontWeight.w400,
                    color: isDark ? Colors.white54 : Colors.black45,
                    height: 1.3,
                  ),
                ),
              if (movie.releaseYear != null &&
                  movie.lang != null &&
                  movie.lang!.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: Icon(
                    Icons.circle,
                    size: 3,
                    color: isDark ? Colors.white38 : Colors.black26,
                  ),
                ),
              if (movie.lang != null && movie.lang!.isNotEmpty)
                Flexible(
                  child: Text(
                    movie.lang!,
                    style: GoogleFonts.libreFranklin(
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      color: isDark ? Colors.white54 : Colors.black45,
                      height: 1.3,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
