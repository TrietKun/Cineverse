import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../shared/widgets/cached_image.dart';
import '../../../../shared/widgets/rating_badge.dart';
import '../../domain/entities/movie_entity.dart';
import '../providers/home_provider.dart';

/// Full-screen paginated grid of movies for a single category.
///
/// Receives the category title and [MovieCategory] via GoRouter `extra`.
/// Implements infinite scroll pagination by loading the next page when
/// the user scrolls near the bottom.
class SeeAllPage extends HookConsumerWidget {
  const SeeAllPage({
    super.key,
    required this.title,
    required this.category,
  });

  final String title;
  final MovieCategory category;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = AppColors.dark;

    final currentPage = useState(1);
    final allMovies = useState<List<Movie>>([]);
    final hasMore = useState(true);
    final isLoadingMore = useState(false);

    // Load first page.
    final firstPageAsync = ref.watch(
      moviesByCategoryProvider(
        (category: category, page: 1),
      ),
    );

    // Populate allMovies when first page loads.
    useEffect(() {
      firstPageAsync.whenData((result) {
        if (allMovies.value.isEmpty) {
          allMovies.value = result.movies;
          hasMore.value = result.page < result.totalPages;
        }
      });
      return null;
    }, [firstPageAsync]);

    Future<void> loadNextPage() async {
      if (isLoadingMore.value || !hasMore.value) return;

      isLoadingMore.value = true;
      final nextPage = currentPage.value + 1;

      try {
        final result = await ref.read(
          moviesByCategoryProvider(
            (category: category, page: nextPage),
          ).future,
        );

        allMovies.value = [...allMovies.value, ...result.movies];
        currentPage.value = nextPage;
        hasMore.value = result.page < result.totalPages;
      } catch (_) {
        // Silently fail -- the user can scroll to retry.
      } finally {
        isLoadingMore.value = false;
      }
    }

    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        backgroundColor: colors.background,
        title: Text(
          title,
          style: AppTypography.titleLarge(color: colors.textPrimary),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: colors.textPrimary),
          onPressed: () => context.pop(),
        ),
      ),
      body: firstPageAsync.when(
        loading: () => const Center(
          child: CircularProgressIndicator(color: AppColors.primaryAccent),
        ),
        error: (error, _) => _SeeAllError(
          onRetry: () => ref.invalidate(
            moviesByCategoryProvider(
              (category: category, page: 1),
            ),
          ),
        ),
        data: (_) => NotificationListener<ScrollNotification>(
          onNotification: (notification) {
            if (notification is ScrollEndNotification &&
                notification.metrics.extentAfter < 300) {
              loadNextPage();
            }
            return false;
          },
          child: GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.55,
              crossAxisSpacing: 12,
              mainAxisSpacing: 16,
            ),
            itemCount: allMovies.value.length + (hasMore.value ? 1 : 0),
            itemBuilder: (context, index) {
              if (index >= allMovies.value.length) {
                return const Center(
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: CircularProgressIndicator(
                      color: AppColors.primaryAccent,
                      strokeWidth: 2,
                    ),
                  ),
                );
              }
              return _SeeAllMovieCard(movie: allMovies.value[index]);
            },
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Movie grid card
// ---------------------------------------------------------------------------

class _SeeAllMovieCard extends StatelessWidget {
  const _SeeAllMovieCard({required this.movie});

  final Movie movie;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.dark;

    return GestureDetector(
      onTap: () => context.push('/movie/${movie.slug}'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Poster.
          Expanded(
            child: Hero(
              tag: 'movie_poster_${movie.slug}',
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: CachedImage(
                  path: movie.thumbUrl ?? movie.posterUrl,
                  imageType: ImageType.poster,
                  fit: BoxFit.cover,
                  width: double.infinity,
                ),
              ),
            ),
          ),

          const SizedBox(height: 8),

          // Title.
          Text(
            movie.displayTitle,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: AppTypography.titleSmall(color: colors.textPrimary),
          ),

          const SizedBox(height: 4),

          // Rating and year.
          Row(
            children: [
              if (movie.voteAverage > 0)
                RatingBadge(
                  rating: movie.voteAverage,
                  size: RatingBadgeSize.small,
                ),
              if (movie.voteAverage > 0 && movie.year > 0)
                const SizedBox(width: 8),
              if (movie.year > 0)
                Text(
                  movie.releaseYear,
                  style: AppTypography.bodySmall(color: colors.textSecondary),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Error widget
// ---------------------------------------------------------------------------

class _SeeAllError extends StatelessWidget {
  const _SeeAllError({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.dark;

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.error_outline, color: colors.error, size: 48),
          const SizedBox(height: 12),
          Text(
            AppStrings.errorGeneric,
            style: AppTypography.bodyLarge(color: colors.textSecondary),
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: onRetry,
            icon: const Icon(Icons.refresh),
            label: Text(AppStrings.retry),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryAccent,
              foregroundColor: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
