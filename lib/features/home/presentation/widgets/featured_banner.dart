import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../domain/entities/movie_entity.dart';
import '../providers/home_provider.dart';

/// Auto-scrolling cinematic banner carousel of featured (now playing) movies.
///
/// Displays full-width backdrop images with dark gradient overlays,
/// a gold "NOW PLAYING" label, Playfair Display title, and gold page
/// indicator dots. Taps navigate to the movie detail screen.
class FeaturedBanner extends HookConsumerWidget {
  const FeaturedBanner({super.key});

  static const double bannerHeight = 420;
  static const Duration _autoScrollInterval = Duration(seconds: 4);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final featuredAsync = ref.watch(featuredMoviesProvider);

    return featuredAsync.when(
      loading: () => const _BannerShimmer(),
      error: (_, __) => const SizedBox(height: bannerHeight),
      data: (movies) {
        if (movies.isEmpty) return const SizedBox(height: bannerHeight);

        return _BannerPageView(movies: movies);
      },
    );
  }
}

class _BannerPageView extends HookWidget {
  const _BannerPageView({
    required this.movies,
  });

  final List<Movie> movies;

  @override
  Widget build(BuildContext context) {
    final pageController = usePageController();
    final currentPage = useState(0);
    final pageOffset = useState(0.0);

    // Track page scroll position for parallax.
    useEffect(() {
      void listener() {
        if (pageController.hasClients && pageController.page != null) {
          pageOffset.value = pageController.page!;
        }
      }

      pageController.addListener(listener);
      return () => pageController.removeListener(listener);
    }, [pageController]);

    // Auto-scroll timer.
    useEffect(() {
      final timer =
          Timer.periodic(FeaturedBanner._autoScrollInterval, (_) {
        if (!pageController.hasClients) return;
        final next = (currentPage.value + 1) % movies.length;
        pageController.animateToPage(
          next,
          duration: const Duration(milliseconds: 600),
          curve: Curves.easeInOutCubic,
        );
      });
      return timer.cancel;
    }, [movies.length]);

    return SizedBox(
      height: FeaturedBanner.bannerHeight,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          PageView.builder(
            controller: pageController,
            itemCount: movies.length,
            physics: const BouncingScrollPhysics(),
            onPageChanged: (index) => currentPage.value = index,
            itemBuilder: (context, index) {
              return _BannerItem(
                movie: movies[index],
                pageIndex: index,
                pageOffset: pageOffset.value,
                isActive: index == currentPage.value,
              );
            },
          ),
          // Gold page indicator dots.
          Positioned(
            bottom: 20,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(movies.length, (index) {
                final isActive = index == currentPage.value;
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOutCubic,
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  width: isActive ? 24 : 6,
                  height: 6,
                  decoration: BoxDecoration(
                    color: isActive
                        ? AppColors.gold
                        : Colors.white.withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(3),
                    boxShadow: isActive
                        ? [
                            BoxShadow(
                              color: AppColors.gold.withValues(alpha: 0.4),
                              blurRadius: 6,
                              spreadRadius: 1,
                            ),
                          ]
                        : null,
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}

class _BannerItem extends StatelessWidget {
  const _BannerItem({
    required this.movie,
    required this.pageIndex,
    required this.pageOffset,
    required this.isActive,
  });

  final Movie movie;
  final int pageIndex;
  final double pageOffset;
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    final backdropUrl = movie.posterUrl ?? movie.thumbUrl;

    final parallaxOffset = (pageOffset - pageIndex) * 80.0;

    final year = movie.year > 0 ? movie.releaseYear : null;

    return GestureDetector(
      onTap: () => context.push('/movie/${movie.slug}'),
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Backdrop image with parallax.
          if (backdropUrl != null)
            Transform.translate(
              offset: Offset(parallaxOffset, 0),
              child: CachedNetworkImage(
                imageUrl: backdropUrl,
                fit: BoxFit.cover,
                width: MediaQuery.sizeOf(context).width + 80,
                placeholder: (_, __) => Container(
                  color: AppColors.darkAbyss,
                ),
                errorWidget: (_, __, ___) => Container(
                  color: AppColors.darkAbyss,
                  child: const Icon(Icons.movie, size: 48, color: Colors.white24),
                ),
              ),
            )
          else
            Container(
              color: AppColors.darkAbyss,
              child:
                  const Icon(Icons.movie, size: 48, color: Colors.white24),
            ),

          // Left-edge dark gradient for cinematic feel.
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [
                    Color(0xCC0F0F1E),
                    Colors.transparent,
                  ],
                  stops: [0.0, 0.5],
                ),
              ),
            ),
          ),

          // Bottom gradient overlay -- deep cinematic fade.
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  Colors.transparent,
                  AppColors.darkAbyss.withValues(alpha: 0.6),
                  AppColors.darkAbyss.withValues(alpha: 0.95),
                  AppColors.darkAbyss,
                ],
                stops: const [0.0, 0.3, 0.6, 0.8, 1.0],
              ),
            ),
          ),

          // Content overlay with animated entrance.
          Positioned(
            left: 20,
            right: 20,
            bottom: 44,
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 350),
              curve: Curves.easeOutCubic,
              opacity: isActive ? 1.0 : 0.0,
              child: AnimatedSlide(
                duration: const Duration(milliseconds: 400),
                curve: Curves.easeOutCubic,
                offset: isActive ? Offset.zero : const Offset(0, 0.15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Gold "NOW PLAYING" label.
                    Text(
                      '\u2605 NOW PLAYING',
                      style: AppTypography.goldLabel(),
                    ),

                    const SizedBox(height: 8),

                    // Title in Playfair Display.
                    Text(
                      movie.displayTitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.headlineLarge(
                        color: Colors.white,
                      ),
                    ),

                    const SizedBox(height: 8),

                    // Meta row: year and rating.
                    Row(
                      children: [
                        if (year != null) ...[
                          Text(
                            year,
                            style: AppTypography.bodySmall(
                              color: Colors.white60,
                            ),
                          ),
                          Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 6),
                            child: Text(
                              '\u00B7',
                              style: AppTypography.bodySmall(
                                color: Colors.white30,
                              ),
                            ),
                          ),
                        ],
                        Icon(
                          Icons.star_rounded,
                          size: 14,
                          color: AppColors.gold,
                        ),
                        const SizedBox(width: 3),
                        Text(
                          movie.voteAverage.toStringAsFixed(1),
                          style: AppTypography.bodySmall(
                            color: AppColors.gold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Shimmer placeholder
// ---------------------------------------------------------------------------

class _BannerShimmer extends StatelessWidget {
  const _BannerShimmer();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: FeaturedBanner.bannerHeight,
      child: Shimmer.fromColors(
        baseColor: AppColors.darkInk,
        highlightColor: AppColors.darkSurface,
        child: Container(
          color: AppColors.darkInk,
        ),
      ),
    );
  }
}
