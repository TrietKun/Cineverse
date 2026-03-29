import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../shared/widgets/animated_list_item.dart';
import '../../domain/entities/movie_entity.dart';

/// A horizontal movie section with a cinematic section header and
/// gold-accented movie cards.
///
/// Displays a horizontally scrollable list of poster cards. Each card
/// shows the poster image with a bottom gradient overlay for the title
/// and a compact gold rating badge in the top-right corner.
///
/// When [isLoading] is true, shimmer placeholders are shown instead.
class MovieSection extends StatelessWidget {
  const MovieSection({
    super.key,
    required this.title,
    required this.movies,
    this.isLoading = false,
    this.onSeeAll,
    this.heroTagPrefix,
  });

  final String title;
  final List<Movie> movies;
  final bool isLoading;
  final VoidCallback? onSeeAll;
  final String? heroTagPrefix;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section header with Playfair title + gold "SEE ALL" action.
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: AppTypography.titleLarge(
                  color: Colors.white,
                ),
              ),
              if (onSeeAll != null)
                GestureDetector(
                  onTap: onSeeAll,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'SEE ALL',
                        style: AppTypography.labelSmall(
                          color: AppColors.gold,
                        ),
                      ),
                      const SizedBox(width: 2),
                      Icon(
                        Icons.arrow_forward_ios_rounded,
                        size: 10,
                        color: AppColors.gold,
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 12),

        // Horizontal card list.
        SizedBox(
          height: 220,
          child: isLoading
              ? const _SectionShimmer()
              : ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: movies.length,
                  itemBuilder: (context, index) {
                    return StaggeredAnimationBuilder(
                      index: index,
                      baseDelay: const Duration(milliseconds: 60),
                      duration: const Duration(milliseconds: 350),
                      offset: 24.0,
                      child: _CinematicMovieCard(
                        movie: movies[index],
                        heroTagPrefix: heroTagPrefix ?? title,
                        index: index,
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Cinematic Movie Card
// ---------------------------------------------------------------------------

class _CinematicMovieCard extends StatefulWidget {
  const _CinematicMovieCard({
    required this.movie,
    required this.heroTagPrefix,
    required this.index,
  });

  final Movie movie;
  final String heroTagPrefix;
  final int index;

  static const double cardWidth = 130;
  static const double cardHeight = 195;

  @override
  State<_CinematicMovieCard> createState() => _CinematicMovieCardState();
}

class _CinematicMovieCardState extends State<_CinematicMovieCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _scaleController;
  late final Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _scaleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 120),
      reverseDuration: const Duration(milliseconds: 200),
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(
        parent: _scaleController,
        curve: Curves.easeOutCubic,
        reverseCurve: Curves.elasticOut,
      ),
    );
  }

  @override
  void dispose() {
    _scaleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final movie = widget.movie;
    final posterUrl = movie.thumbUrl ?? movie.posterUrl;

    return GestureDetector(
      onTap: () => context.push('/movie/${movie.slug}'),
      onTapDown: (_) => _scaleController.forward(),
      onTapUp: (_) => _scaleController.reverse(),
      onTapCancel: () => _scaleController.reverse(),
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: Container(
          width: _CinematicMovieCard.cardWidth,
          height: _CinematicMovieCard.cardHeight,
          margin: const EdgeInsets.only(right: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.3),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: Stack(
              fit: StackFit.expand,
              children: [
                // Poster image.
                if (posterUrl != null)
                  Hero(
                    tag:
                        '${widget.heroTagPrefix}_movie_poster_${movie.slug}',
                    child: CachedNetworkImage(
                      imageUrl: posterUrl,
                      fit: BoxFit.cover,
                      placeholder: (_, __) => Container(
                        color: AppColors.darkInk,
                      ),
                      errorWidget: (_, __, ___) => Container(
                        color: AppColors.darkInk,
                        child: Icon(
                          Icons.movie,
                          color: Colors.white.withValues(alpha: 0.2),
                        ),
                      ),
                    ),
                  )
                else
                  Container(
                    color: AppColors.darkInk,
                    child: Icon(
                      Icons.movie,
                      color: Colors.white.withValues(alpha: 0.2),
                      size: 40,
                    ),
                  ),

                // Bottom gradient overlay for title.
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  height: 70,
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withValues(alpha: 0.85),
                        ],
                      ),
                    ),
                    padding: const EdgeInsets.fromLTRB(8, 24, 8, 8),
                    alignment: Alignment.bottomLeft,
                    child: Text(
                      movie.displayTitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.bodySmall(
                        color: Colors.white,
                      ).copyWith(fontWeight: FontWeight.w500),
                    ),
                  ),
                ),

                // Gold rating badge -- top right.
                Positioned(
                  top: 6,
                  right: 6,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 6, vertical: 3),
                    decoration: BoxDecoration(
                      gradient: AppColors.goldGradient,
                      borderRadius: BorderRadius.circular(6),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.gold.withValues(alpha: 0.3),
                          blurRadius: 4,
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.star_rounded,
                          size: 10,
                          color: Colors.white,
                        ),
                        const SizedBox(width: 2),
                        Text(
                          movie.voteAverage.toStringAsFixed(1),
                          style: AppTypography.caption(
                            color: Colors.white,
                          ).copyWith(
                            fontWeight: FontWeight.w700,
                            fontSize: 9,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Shimmer placeholder for the section
// ---------------------------------------------------------------------------

class _SectionShimmer extends StatelessWidget {
  const _SectionShimmer();

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColors.darkInk,
      highlightColor: AppColors.darkSurface,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: 5,
        itemBuilder: (_, __) {
          return Container(
            width: _CinematicMovieCard.cardWidth,
            height: _CinematicMovieCard.cardHeight,
            margin: const EdgeInsets.only(right: 12),
            decoration: BoxDecoration(
              color: AppColors.darkInk,
              borderRadius: BorderRadius.circular(14),
            ),
          );
        },
      ),
    );
  }
}
