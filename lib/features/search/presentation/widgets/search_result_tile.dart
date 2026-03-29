import 'package:flutter/material.dart';

import 'package:cineverse/core/theme/app_colors.dart';
import 'package:cineverse/core/theme/app_typography.dart';
import 'package:cineverse/features/home/domain/entities/movie_entity.dart';
import 'package:cineverse/shared/widgets/cached_image.dart';
import 'package:cineverse/shared/widgets/rating_badge.dart';

/// A list tile that displays a search result movie with a poster thumbnail,
/// title, subtitle (year + quality + lang), and rating.
class SearchResultTile extends StatelessWidget {
  const SearchResultTile({
    super.key,
    required this.movie,
    this.onTap,
  });

  final Movie movie;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.dark;

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Poster thumbnail
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: SizedBox(
                width: 60,
                height: 90,
                child: CachedImage(
                  path: movie.thumbUrl ?? movie.posterUrl,
                  imageType: ImageType.small,
                  width: 60,
                  height: 90,
                ),
              ),
            ),

            const SizedBox(width: 12),

            // Text content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    movie.displayTitle,
                    style: AppTypography.titleSmall(color: colors.textPrimary),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),

                  if (movie.originName.isNotEmpty &&
                      movie.originName != movie.name)
                    Padding(
                      padding: const EdgeInsets.only(top: 2),
                      child: Text(
                        movie.originName,
                        style:
                            AppTypography.bodySmall(color: colors.textSecondary),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),

                  const SizedBox(height: 4),

                  // Info row: type + year + quality
                  Wrap(
                    spacing: 8,
                    children: [
                      _TypeBadge(type: movie.type),
                      if (movie.year > 0)
                        Text(
                          movie.releaseYear,
                          style: AppTypography.bodySmall(
                              color: colors.textSecondary),
                        ),
                      if (movie.quality.isNotEmpty)
                        Text(
                          movie.quality,
                          style: AppTypography.bodySmall(
                              color: colors.textSecondary),
                        ),
                    ],
                  ),

                  const SizedBox(height: 4),

                  // Rating + lang
                  Row(
                    children: [
                      if (movie.voteAverage > 0)
                        RatingBadge(
                          rating: movie.voteAverage,
                          size: RatingBadgeSize.small,
                        ),
                      if (movie.voteAverage > 0 && movie.lang.isNotEmpty)
                        const SizedBox(width: 8),
                      if (movie.lang.isNotEmpty)
                        Text(
                          movie.lang,
                          style: AppTypography.bodySmall(
                              color: colors.textSecondary),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Type badge
// ---------------------------------------------------------------------------

class _TypeBadge extends StatelessWidget {
  const _TypeBadge({required this.type});

  final String type;

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    final Color bgColor;
    switch (type) {
      case 'single':
        bgColor = AppColors.primaryAccent;
      case 'series':
        bgColor = const Color(0xFF3498DB);
      case 'hoathinh':
        bgColor = const Color(0xFF2ECC71);
      case 'tvshows':
        bgColor = const Color(0xFFE67E22);
      default:
        bgColor = Colors.grey;
    }

    final String label;
    switch (type) {
      case 'single':
        label = 'Phim lẻ';
      case 'series':
        label = 'Phim bộ';
      case 'hoathinh':
        label = 'Hoạt hình';
      case 'tvshows':
        label = 'TV Shows';
      default:
        label = type;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: isDark ? bgColor.withValues(alpha: 0.8) : bgColor,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        label,
        style: AppTypography.caption(color: Colors.white),
      ),
    );
  }
}
