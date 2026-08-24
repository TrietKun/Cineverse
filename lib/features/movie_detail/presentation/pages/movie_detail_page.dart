import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:share_plus/share_plus.dart';

import 'package:cineverse/core/l10n/app_localizations.dart';
import 'package:cineverse/core/theme/app_colors.dart';
import 'package:cineverse/core/theme/app_typography.dart';
import 'package:cineverse/shared/widgets/animated_list_item.dart';
import 'package:cineverse/shared/widgets/cached_image.dart';
import 'package:cineverse/shared/widgets/error_view.dart';
import 'package:cineverse/features/movie_detail/domain/entities/movie_detail_entity.dart';
import 'package:cineverse/features/movie_detail/presentation/providers/movie_detail_provider.dart';
import 'package:cineverse/features/movie_detail/presentation/widgets/episode_list.dart';
import 'package:cineverse/features/movie_detail/presentation/widgets/episode_player.dart';
import 'package:cineverse/features/movie_detail/presentation/widgets/movie_info_header.dart';
import 'package:cineverse/features/watchlist/domain/entities/watchlist_entity.dart';
import 'package:cineverse/features/watchlist/presentation/providers/watchlist_provider.dart';
import 'package:cineverse/features/movie_detail/presentation/widgets/trailer_player.dart';

/// Full movie detail page with cinematic premium design.
///
/// Features:
/// - Collapsible backdrop header with gradient overlay
/// - Glass-style back/share buttons
/// - Playfair Display title with gold accents
/// - Glass-style stats card
/// - Gold gradient trailer button
/// - Cast with gold-bordered avatars
/// - Similar + Recommended sections
class MovieDetailPage extends ConsumerWidget {
  const MovieDetailPage({
    super.key,
    required this.slug,
  });

  final String slug;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final detailAsync = ref.watch(movieDetailProvider(slug));

    return Scaffold(
      backgroundColor: AppColors.darkAbyss,
      body: detailAsync.when(
        loading: () => const Center(
          child: CircularProgressIndicator(
            color: AppColors.gold,
            strokeWidth: 2,
          ),
        ),
        error: (error, _) => ErrorView(
          message: error.toString(),
          onRetry: () => ref.invalidate(movieDetailProvider(slug)),
        ),
        data: (movie) => _MovieDetailContent(
          movie: movie,
          slug: slug,
        ),
      ),
    );
  }
}

class _MovieDetailContent extends ConsumerStatefulWidget {
  const _MovieDetailContent({
    required this.movie,
    required this.slug,
  });

  final MovieDetail movie;
  final String slug;

  @override
  ConsumerState<_MovieDetailContent> createState() =>
      _MovieDetailContentState();
}

class _MovieDetailContentState extends ConsumerState<_MovieDetailContent> {
  bool _isOverviewExpanded = false;

  @override
  Widget build(BuildContext context) {
    final movie = widget.movie;
    final l10n = AppLocalizations.of(context);

    return CustomScrollView(
      slivers: [
        // ---------------------------------------------------------------
        // Cinematic collapsible backdrop header
        // ---------------------------------------------------------------
        SliverAppBar(
          expandedHeight: 350,
          pinned: true,
          stretch: true,
          backgroundColor: AppColors.darkAbyss,
          leading: _GlassButton(
            icon: Icons.arrow_back_rounded,
            onPressed: () => context.pop(),
          ),
          actions: [
            _GlassButton(
              icon: Icons.share_rounded,
              onPressed: () => _shareMovie(movie),
            ),
            const SizedBox(width: 8),
          ],
          title: null,
          flexibleSpace: FlexibleSpaceBar(
            title: Text(
              movie.displayTitle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTypography.titleSmall(color: Colors.white),
            ),
            titlePadding:
                const EdgeInsets.only(left: 56, right: 56, bottom: 16),
            collapseMode: CollapseMode.parallax,
            background: _BackdropImage(imageUrl: movie.posterUrl ?? movie.thumbUrl),
          ),
        ),

        // ---------------------------------------------------------------
        // Body content
        // ---------------------------------------------------------------
        SliverToBoxAdapter(
          child: FadeSlideAnimation(
            duration: const Duration(milliseconds: 400),
            delay: const Duration(milliseconds: 100),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 20),

                  // Movie info: title, tagline, genres, meta, stats.
                  MovieInfoHeader(movie: movie),

                  const SizedBox(height: 20),

                  // Action buttons.
                  _ActionSection(movie: movie, slug: widget.slug),

                  // Watch Now button (if episodes available).
                  if (movie.hasEpisodes) ...[
                    const SizedBox(height: 16),
                    _WatchNowButton(movie: movie),
                  ],

                  const SizedBox(height: 24),

                  _CinematicDivider(),

                  const SizedBox(height: 20),

                  // Overview section.
                  _SectionTitle(title: l10n.overview),
                  const SizedBox(height: 10),
                  _ExpandableOverview(
                    text: movie.cleanContent.isNotEmpty
                        ? movie.cleanContent
                        : l10n.noOverview,
                    isExpanded: _isOverviewExpanded,
                    onToggle: () {
                      setState(() {
                        _isOverviewExpanded = !_isOverviewExpanded;
                      });
                    },
                  ),

                  const SizedBox(height: 24),

                  _CinematicDivider(),

                  const SizedBox(height: 20),

                  // Actors section.
                  if (movie.actors.isNotEmpty) ...[
                    _SectionTitle(title: l10n.cast),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      children: movie.actors.map((actor) {
                        return Chip(
                          label: Text(
                            actor,
                            style: AppTypography.bodySmall(color: Colors.white70),
                          ),
                          backgroundColor: AppColors.darkInk,
                          side: BorderSide(
                            color: AppColors.gold.withValues(alpha: 0.2),
                          ),
                        );
                      }).toList(),
                    ),
                  ],

                  if (movie.directors.isNotEmpty) ...[
                    const SizedBox(height: 20),
                    _CinematicDivider(),
                    const SizedBox(height: 20),
                    _SectionTitle(title: 'Director'),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      children: movie.directors.map((director) {
                        return Chip(
                          label: Text(
                            director,
                            style: AppTypography.bodySmall(color: Colors.white70),
                          ),
                          backgroundColor: AppColors.darkInk,
                          side: BorderSide(
                            color: AppColors.gold.withValues(alpha: 0.2),
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),

        // Episode list section.
        if (movie.hasEpisodes) ...[
          SliverToBoxAdapter(
            child: FadeSlideAnimation(
              delay: const Duration(milliseconds: 300),
              duration: const Duration(milliseconds: 350),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 24),
                    _CinematicDivider(),
                    const SizedBox(height: 20),
                    _SectionTitle(title: 'Danh sách tập'),
                    const SizedBox(height: 12),
                  ],
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: FadeSlideAnimation(
              delay: const Duration(milliseconds: 400),
              duration: const Duration(milliseconds: 350),
              child: EpisodeList(
                episodes: movie.episodes,
                onEpisodeTap: (episode, serverName) {
                  final sources = episodePlaybackSources(
                    movie: movie,
                    episode: episode,
                  );
                  if (sources.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(l10n.noPlaybackSource)),
                    );
                    return;
                  }
                  EpisodePlayer.show(
                    context,
                    sources: sources,
                    title: '${movie.displayTitle} - Tập ${episode.name}',
                  );
                },
              ),
            ),
          ),
        ],

        // Bottom padding.
        const SliverToBoxAdapter(child: SizedBox(height: 40)),
      ],
    );
  }

  void _shareMovie(MovieDetail movie) {
    Share.share(
      'Check out "${movie.displayTitle}" on CineVerse!\n'
      'https://ophim17.cc/phim/${movie.slug}',
    );
  }
}

// ---------------------------------------------------------------------------
// Glass-style circular button (back / share)
// ---------------------------------------------------------------------------

class _GlassButton extends StatelessWidget {
  const _GlassButton({
    required this.icon,
    required this.onPressed,
  });

  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: GestureDetector(
        onTap: onPressed,
        child: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.darkInk.withValues(alpha: 0.6),
            border: Border.all(
              color: AppColors.gold.withValues(alpha: 0.1),
            ),
          ),
          child: Icon(icon, color: Colors.white, size: 20),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Backdrop image with gradient overlay
// ---------------------------------------------------------------------------

class _BackdropImage extends StatelessWidget {
  const _BackdropImage({this.imageUrl});

  final String? imageUrl;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        if (imageUrl != null)
          CachedImage(
            path: imageUrl,
            imageType: ImageType.backdrop,
            fit: BoxFit.cover,
          )
        else
          Container(
            color: AppColors.darkAbyss,
            child: const Icon(Icons.movie_rounded, size: 64,
                color: Colors.white12),
          ),
        // Bottom gradient fade to scaffold background.
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          height: 160,
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  AppColors.darkAbyss.withValues(alpha: 0.4),
                  AppColors.darkAbyss,
                ],
                stops: const [0.0, 0.5, 1.0],
              ),
            ),
          ),
        ),
        // Top vignette for status bar readability.
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          height: 100,
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withValues(alpha: 0.5),
                  Colors.transparent,
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Section title with gold accent bar
// ---------------------------------------------------------------------------

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 3,
          height: 18,
          decoration: BoxDecoration(
            gradient: AppColors.goldGradient,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 10),
        Text(
          title,
          style: AppTypography.titleMedium(color: Colors.white),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Watch Now button
// ---------------------------------------------------------------------------

class _WatchNowButton extends StatelessWidget {
  const _WatchNowButton({required this.movie});

  final MovieDetail movie;

  @override
  Widget build(BuildContext context) {
    // Get the first available episode.
    final firstEp = movie.episodes
        .expand((e) => e.serverData)
        .where((d) => d.linkEmbed != null && d.linkEmbed!.isNotEmpty)
        .firstOrNull;

    if (firstEp == null) return const SizedBox.shrink();

    return SizedBox(
      width: double.infinity,
      height: 52,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFFE50914), Color(0xFFB20710)],
          ),
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFE50914).withValues(alpha: 0.4),
              blurRadius: 16,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: () {
              EpisodePlayer.show(
                context,
                sources: episodePlaybackSources(
                  movie: movie,
                  episode: firstEp,
                ),
                title: '${movie.displayTitle} - Tập ${firstEp.name}',
              );
            },
            child: const Center(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.play_circle_filled_rounded,
                    color: Colors.white,
                    size: 26,
                  ),
                  SizedBox(width: 10),
                  Text(
                    'Xem Phim',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.5,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Cinematic divider
// ---------------------------------------------------------------------------

class _CinematicDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 1,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.transparent,
            AppColors.gold.withValues(alpha: 0.15),
            Colors.transparent,
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Expandable overview text
// ---------------------------------------------------------------------------

class _ExpandableOverview extends StatelessWidget {
  const _ExpandableOverview({
    required this.text,
    required this.isExpanded,
    required this.onToggle,
  });

  final String text;
  final bool isExpanded;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AnimatedCrossFade(
          firstChild: Text(
            text,
            maxLines: 4,
            overflow: TextOverflow.ellipsis,
            style: AppTypography.bodyMedium(color: Colors.white70),
          ),
          secondChild: Text(
            text,
            style: AppTypography.bodyMedium(color: Colors.white70),
          ),
          crossFadeState: isExpanded
              ? CrossFadeState.showSecond
              : CrossFadeState.showFirst,
          duration: const Duration(milliseconds: 300),
          sizeCurve: Curves.easeInOutCubic,
          firstCurve: Curves.easeInOutCubic,
          secondCurve: Curves.easeInOutCubic,
        ),
        if (text.length > 200)
          GestureDetector(
            onTap: onToggle,
            child: Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(
                isExpanded
                    ? AppLocalizations.of(context).showLess
                    : AppLocalizations.of(context).readMore,
                style: AppTypography.labelMedium(
                  color: AppColors.gold,
                ),
              ),
            ),
          ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Action section (trailer button + icon buttons)
// ---------------------------------------------------------------------------

class _ActionSection extends ConsumerWidget {
  const _ActionSection({
    required this.movie,
    required this.slug,
  });

  final MovieDetail movie;
  final String slug;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isInWatchlist = ref.watch(isInWatchlistProvider(slug));
    final l10n = AppLocalizations.of(context);

    return Column(
      children: [
        // Trailer button (if available).
        if (movie.hasTrailer)
          SizedBox(
            width: double.infinity,
            height: 48,
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: AppColors.goldGradient,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.gold.withValues(alpha: 0.3),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(14),
                  onTap: () {
                    TrailerPlayer.show(
                      context,
                      videoKey: _extractYoutubeKey(movie.trailerUrl!),
                      title: movie.displayTitle,
                    );
                  },
                  child: Center(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.play_arrow_rounded,
                          color: Colors.white,
                          size: 22,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          l10n.playTrailer,
                          style: AppTypography.labelLarge(
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),

        const SizedBox(height: 14),

        // Row of icon action buttons.
        Row(
          children: [
            Expanded(
              child: _IconActionButton(
                icon: isInWatchlist
                    ? Icons.favorite_rounded
                    : Icons.favorite_border_rounded,
                label: l10n.addToWatchlist,
                isActive: isInWatchlist,
                onPressed: () async {
                  final item = WatchlistItem(
                    slug: movie.slug,
                    title: movie.displayTitle,
                    thumbUrl: movie.thumbUrl,
                    posterUrl: movie.posterUrl,
                    voteAverage: movie.voteAverage,
                    year: movie.year,
                    quality: movie.quality,
                    lang: movie.lang,
                    episodeCurrent: movie.episodeCurrent,
                    addedAt: DateTime.now(),
                  );
                  final added = await ref
                      .read(watchlistProvider.notifier)
                      .toggleWatchlist(item);
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          added
                              ? l10n.addedToWatchlist
                              : l10n.removedFromWatchlist,
                        ),
                        backgroundColor: AppColors.darkInk,
                      ),
                    );
                  }
                },
              ),
            ),
            const SizedBox(width: 10),

            Expanded(
              child: _IconActionButton(
                icon: Icons.share_rounded,
                label: 'Share',
                onPressed: () {
                  Share.share(
                    'Check out "${movie.displayTitle}" on CineVerse!\n'
                    'https://ophim17.cc/phim/${movie.slug}',
                  );
                },
              ),
            ),
          ],
        ),
      ],
    );
  }

  String _extractYoutubeKey(String url) {
    final uri = Uri.tryParse(url);
    if (uri == null) return url;
    return uri.queryParameters['v'] ?? uri.pathSegments.last;
  }
}

/// A glass-style icon action button (watchlist, rate, share).
class _IconActionButton extends StatelessWidget {
  const _IconActionButton({
    required this.icon,
    required this.label,
    required this.onPressed,
    this.isActive = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback onPressed;
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        height: 44,
        decoration: BoxDecoration(
          color: isActive
              ? AppColors.gold.withValues(alpha: 0.15)
              : AppColors.darkInk,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isActive
                ? AppColors.gold.withValues(alpha: 0.4)
                : AppColors.gold.withValues(alpha: 0.08),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 18,
              color: isActive ? AppColors.gold : Colors.white60,
            ),
            const SizedBox(width: 6),
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.caption(
                  color: isActive ? AppColors.gold : Colors.white60,
                ).copyWith(fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Horizontal movie list (similar / recommended)
// ---------------------------------------------------------------------------

// Similar/Recommended sections removed — OPhim API does not have these endpoints.
