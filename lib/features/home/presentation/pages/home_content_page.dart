import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../shared/widgets/animated_list_item.dart';
import '../providers/home_provider.dart';
import '../widgets/featured_banner.dart';
import '../widgets/movie_section.dart';

/// The scrollable home content with a cinematic premium design.
///
/// Layout:
/// 1. A featured banner carousel (now playing movies) with parallax backdrop.
/// 2. Horizontal sections for Trending, Now Playing, Top Rated, and Upcoming.
///
/// Supports pull-to-refresh to reload all data simultaneously.
/// Each section animates in with a staggered fade + slide-up effect.
class HomeContentPage extends HookConsumerWidget {
  const HomeContentPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final singleMoviesAsync = ref.watch(popularMoviesProvider);
    final tvSeriesAsync = ref.watch(topRatedMoviesProvider);
    final animationAsync = ref.watch(trendingMoviesProvider);
    final upcomingAsync = ref.watch(upcomingMoviesProvider);

    final l10n = AppLocalizations.of(context);

    return RefreshIndicator(
      color: AppColors.gold,
      backgroundColor: AppColors.darkAbyss,
      onRefresh: () async {
        ref.invalidate(nowPlayingProvider);
        ref.invalidate(popularMoviesProvider);
        ref.invalidate(topRatedMoviesProvider);
        ref.invalidate(trendingMoviesProvider);
        ref.invalidate(upcomingMoviesProvider);

        await ref.read(nowPlayingProvider.future);
      },
      child: CustomScrollView(
        slivers: [
          // Cinematic app bar -- transparent over the banner.
          SliverAppBar(
            pinned: true,
            floating: true,
            snap: true,
            backgroundColor: AppColors.darkAbyss,
            surfaceTintColor: Colors.transparent,
            elevation: 0,
            title: Text(
              l10n.appName,
              style: AppTypography.headlineMedium(
                color: AppColors.gold,
              ),
            ),
            centerTitle: false,
            actions: [
              IconButton(
                onPressed: () {},
                icon: Icon(
                  Icons.notifications_outlined,
                  color: Colors.white.withValues(alpha: 0.7),
                ),
                tooltip: l10n.notifications,
              ),
              Padding(
                padding: const EdgeInsets.only(right: 12),
                child: Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.darkInk,
                    border: Border.all(
                      color: AppColors.gold.withValues(alpha: 0.3),
                    ),
                  ),
                  child: Icon(
                    Icons.person_rounded,
                    size: 18,
                    color: Colors.white.withValues(alpha: 0.6),
                  ),
                ),
              ),
            ],
          ),

          // Featured banner carousel.
          SliverToBoxAdapter(
            child: FadeSlideAnimation(
              delay: const Duration(milliseconds: 100),
              child: const FeaturedBanner(),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 28)),

          // Phim Lẻ (Single Movies).
          SliverToBoxAdapter(
            child: FadeSlideAnimation(
              delay: const Duration(milliseconds: 300),
              child: singleMoviesAsync.when(
                loading: () => const MovieSection(
                  title: 'Phim Lẻ',
                  movies: [],
                  isLoading: true,
                ),
                error: (error, _) => _ErrorSection(
                  title: 'Phim Lẻ',
                  message: error.toString(),
                  onRetry: () => ref.invalidate(popularMoviesProvider),
                ),
                data: (result) => MovieSection(
                  title: 'Phim Lẻ',
                  movies: result.movies,
                  onSeeAll: () => context.push(
                    '/see-all/${MovieCategory.singleMovies.name}?title=${Uri.encodeComponent('Phim Lẻ')}',
                  ),
                ),
              ),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 24)),

          // Phim Bộ (TV Series).
          SliverToBoxAdapter(
            child: FadeSlideAnimation(
              delay: const Duration(milliseconds: 500),
              child: tvSeriesAsync.when(
                loading: () => const MovieSection(
                  title: 'Phim Bộ',
                  movies: [],
                  isLoading: true,
                ),
                error: (error, _) => _ErrorSection(
                  title: 'Phim Bộ',
                  message: error.toString(),
                  onRetry: () => ref.invalidate(topRatedMoviesProvider),
                ),
                data: (result) => MovieSection(
                  title: 'Phim Bộ',
                  movies: result.movies,
                  onSeeAll: () => context.push(
                    '/see-all/${MovieCategory.tvSeries.name}?title=${Uri.encodeComponent('Phim Bộ')}',
                  ),
                ),
              ),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 24)),

          // Hoạt Hình (Animation).
          SliverToBoxAdapter(
            child: FadeSlideAnimation(
              delay: const Duration(milliseconds: 700),
              child: animationAsync.when(
                loading: () => const MovieSection(
                  title: 'Hoạt Hình',
                  movies: [],
                  isLoading: true,
                ),
                error: (error, _) => _ErrorSection(
                  title: 'Hoạt Hình',
                  message: error.toString(),
                  onRetry: () => ref.invalidate(trendingMoviesProvider),
                ),
                data: (result) => MovieSection(
                  title: 'Hoạt Hình',
                  movies: result.movies,
                  onSeeAll: () => context.push(
                    '/see-all/${MovieCategory.animation.name}?title=${Uri.encodeComponent('Hoạt Hình')}',
                  ),
                ),
              ),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 24)),

          // Phim Sắp Chiếu (Upcoming).
          SliverToBoxAdapter(
            child: FadeSlideAnimation(
              delay: const Duration(milliseconds: 900),
              child: upcomingAsync.when(
                loading: () => const MovieSection(
                  title: 'Sắp Chiếu',
                  movies: [],
                  isLoading: true,
                ),
                error: (error, _) => _ErrorSection(
                  title: 'Sắp Chiếu',
                  message: error.toString(),
                  onRetry: () => ref.invalidate(upcomingMoviesProvider),
                ),
                data: (result) => MovieSection(
                  title: 'Sắp Chiếu',
                  movies: result.movies,
                  onSeeAll: () => context.push(
                    '/see-all/${MovieCategory.upcoming.name}?title=${Uri.encodeComponent('Sắp Chiếu')}',
                  ),
                ),
              ),
            ),
          ),

          // Bottom padding for safe area.
          const SliverToBoxAdapter(child: SizedBox(height: 32)),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Inline error section widget
// ---------------------------------------------------------------------------

class _ErrorSection extends StatelessWidget {
  const _ErrorSection({
    required this.title,
    required this.message,
    required this.onRetry,
  });

  final String title;
  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: AppTypography.titleLarge(color: Colors.white),
          ),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.darkInk,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: AppColors.gold.withValues(alpha: 0.1),
              ),
            ),
            child: Column(
              children: [
                Icon(Icons.error_outline, color: AppColors.crimson, size: 36),
                const SizedBox(height: 8),
                Text(
                  AppLocalizations.of(context).errorGeneric,
                  style: AppTypography.bodyMedium(
                    color: Colors.white60,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                TextButton.icon(
                  onPressed: onRetry,
                  icon: const Icon(Icons.refresh, size: 18),
                  label: Text(AppLocalizations.of(context).retry),
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.gold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
