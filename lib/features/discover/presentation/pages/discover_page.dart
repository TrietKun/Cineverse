import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shimmer/shimmer.dart';

import 'package:cineverse/core/l10n/app_localizations.dart';
import 'package:cineverse/features/discover/presentation/providers/discover_provider.dart';
import 'package:cineverse/features/discover/presentation/widgets/filter_bottom_sheet.dart';
import 'package:cineverse/features/discover/presentation/widgets/genre_filter_chips.dart';
import 'package:cineverse/features/home/domain/entities/movie_entity.dart';
import 'package:cineverse/shared/widgets/empty_state.dart';
import 'package:cineverse/shared/widgets/error_view.dart';

/// Cinematic discover/browse screen with gold accents.
class DiscoverPage extends ConsumerStatefulWidget {
  const DiscoverPage({super.key});

  @override
  ConsumerState<DiscoverPage> createState() => _DiscoverPageState();
}

class _DiscoverPageState extends ConsumerState<DiscoverPage> {
  static const _gold = Color(0xFFC8A96E);
  static const _darkAbyss = Color(0xFF0F0F1E);
  static const _darkInk = Color(0xFF1C1C2E);

  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;

    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.position.pixels;
    final threshold = maxScroll * 0.8;

    if (currentScroll >= threshold) {
      ref.read(discoverNotifierProvider.notifier).loadNextPage();
    }
  }

  @override
  Widget build(BuildContext context) {
    final discoverState = ref.watch(discoverNotifierProvider);
    final filter = ref.watch(discoverFilterProvider);

    return Scaffold(
      backgroundColor: _darkAbyss,
      appBar: AppBar(
        backgroundColor: _darkAbyss,
        surfaceTintColor: Colors.transparent,
        title: Text(
          'DISCOVER',
          style: GoogleFonts.playfairDisplay(
            fontWeight: FontWeight.bold,
            color: Colors.white,
            fontSize: 20,
            letterSpacing: 2,
          ),
        ),
        actions: [
          Stack(
            children: [
              IconButton(
                onPressed: () => FilterBottomSheet.show(context),
                icon: Icon(
                  Icons.tune_rounded,
                  color: _gold,
                ),
              ),
              if (filter.hasActiveFilters)
                Positioned(
                  right: 8,
                  top: 8,
                  child: Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                      color: _gold,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          // Genre filter chips
          const Padding(
            padding: EdgeInsets.only(top: 4, bottom: 12),
            child: GenreFilterChips(),
          ),

          // Active sort indicator
          if (filter.sortField != 'modified.time' || filter.sortType != 'desc')
            Padding(
              padding: const EdgeInsets.only(left: 16, right: 16, bottom: 8),
              child: Row(
                children: [
                  const Icon(
                    Icons.sort_rounded,
                    size: 16,
                    color: Colors.white38,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    filter.sortByLabel,
                    style: GoogleFonts.dmSans(
                      fontSize: 12,
                      color: Colors.white38,
                    ),
                  ),
                ],
              ),
            ),

          // Content area
          Expanded(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              switchInCurve: Curves.easeOutCubic,
              switchOutCurve: Curves.easeInCubic,
              child: _buildContent(discoverState),
            ),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Content builder
  // ---------------------------------------------------------------------------

  Widget _buildContent(DiscoverState state) {
    if (state.isLoading && state.movies.isEmpty) {
      return _buildShimmerGrid();
    }

    if (state.errorMessage != null && state.movies.isEmpty) {
      return ErrorView(
        key: const ValueKey('error'),
        message: state.errorMessage!,
        onRetry: () => ref.read(discoverNotifierProvider.notifier).refresh(),
      );
    }

    if (state.movies.isEmpty) {
      return EmptyState(
        key: const ValueKey('empty'),
        icon: Icons.movie_filter_outlined,
        title: AppLocalizations.of(context).noResults,
        subtitle: AppLocalizations.of(context).noResultsMessage,
      );
    }

    return RefreshIndicator(
      key: const ValueKey('grid'),
      color: _gold,
      onRefresh: () => ref.read(discoverNotifierProvider.notifier).refresh(),
      child: GridView.builder(
        controller: _scrollController,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.65,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
        ),
        itemCount: state.movies.length + (state.isLoadingMore ? 2 : 0),
        itemBuilder: (context, index) {
          if (index >= state.movies.length) {
            return _buildLoadingCard();
          }
          return _AnimatedGridCard(
            movie: state.movies[index],
            index: index,
          );
        },
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Shimmer loading grid
  // ---------------------------------------------------------------------------

  Widget _buildShimmerGrid() {
    return GridView.builder(
      key: const ValueKey('shimmer'),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.55,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: 6,
      itemBuilder: (context, index) {
        return Shimmer.fromColors(
          baseColor: _darkInk,
          highlightColor: _darkInk.withValues(alpha: 0.7),
          child: Container(
            decoration: BoxDecoration(
              color: _darkInk,
              borderRadius: BorderRadius.circular(16),
            ),
          ),
        );
      },
    );
  }

  Widget _buildLoadingCard() {
    return Shimmer.fromColors(
      baseColor: _darkInk,
      highlightColor: _darkInk.withValues(alpha: 0.7),
      child: Container(
        decoration: BoxDecoration(
          color: _darkInk,
          borderRadius: BorderRadius.circular(16),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Animated movie grid card with fade + scale entrance
// ---------------------------------------------------------------------------

class _AnimatedGridCard extends StatefulWidget {
  const _AnimatedGridCard({
    required this.movie,
    required this.index,
  });

  final Movie movie;
  final int index;

  @override
  State<_AnimatedGridCard> createState() => _AnimatedGridCardState();
}

class _AnimatedGridCardState extends State<_AnimatedGridCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fadeAnimation;
  late final Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    );
    _scaleAnimation = Tween<double>(begin: 0.92, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeOutCubic,
      ),
    );

    final delay = Duration(
      milliseconds: (widget.index % 6) * 60,
    );
    Future.delayed(delay, () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: _CinematicMovieCard(movie: widget.movie),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Cinematic movie grid card
// ---------------------------------------------------------------------------

class _CinematicMovieCard extends StatelessWidget {
  const _CinematicMovieCard({required this.movie});

  static const _gold = Color(0xFFC8A96E);
  static const _darkInk = Color(0xFF1C1C2E);

  final Movie movie;

  @override
  Widget build(BuildContext context) {
    final imageUrl = movie.thumbUrl ?? movie.posterUrl;

    final year = movie.year > 0 ? movie.releaseYear : null;

    return GestureDetector(
      onTap: () => context.push('/movie/${movie.slug}'),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.4),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Stack(
            fit: StackFit.expand,
            children: [
              // Poster image
              if (imageUrl != null)
                CachedNetworkImage(
                  imageUrl: imageUrl,
                  fit: BoxFit.cover,
                  placeholder: (_, __) => Container(
                    color: _darkInk,
                    child: const Icon(
                      Icons.movie_outlined,
                      color: Colors.white24,
                      size: 32,
                    ),
                  ),
                  errorWidget: (_, __, ___) => Container(
                    color: _darkInk,
                    child: const Icon(
                      Icons.broken_image_outlined,
                      color: Colors.white24,
                      size: 32,
                    ),
                  ),
                )
              else
                Container(
                  color: _darkInk,
                  child: const Icon(
                    Icons.movie_outlined,
                    color: Colors.white24,
                    size: 32,
                  ),
                ),

              // Bottom gradient overlay with title and year
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.fromLTRB(10, 36, 10, 10),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withValues(alpha: 0.9),
                      ],
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        movie.displayTitle,
                        style: GoogleFonts.playfairDisplay(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                          height: 1.2,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (year != null) ...[
                        const SizedBox(height: 2),
                        Text(
                          year,
                          style: GoogleFonts.dmSans(
                            fontSize: 11,
                            color: Colors.white54,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),

              // Gold rating badge
              if (movie.voteAverage > 0)
                Positioned(
                  top: 8,
                  left: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: _gold,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.star_rounded,
                          size: 12,
                          color: Color(0xFF070710),
                        ),
                        const SizedBox(width: 2),
                        Text(
                          movie.voteAverage.toStringAsFixed(1),
                          style: GoogleFonts.dmSans(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: const Color(0xFF070710),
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
    );
  }
}
