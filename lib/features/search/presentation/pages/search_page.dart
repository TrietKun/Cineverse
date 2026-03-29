import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shimmer/shimmer.dart';

import 'package:cineverse/core/theme/app_colors.dart';
import 'package:cineverse/features/home/domain/entities/movie_entity.dart';
import 'package:cineverse/features/search/presentation/providers/search_provider.dart';
import 'package:cineverse/features/search/presentation/widgets/recent_searches.dart';
import 'package:cineverse/shared/widgets/cached_image.dart';

class SearchPage extends ConsumerStatefulWidget {
  const SearchPage({super.key});

  @override
  ConsumerState<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends ConsumerState<SearchPage>
    with SingleTickerProviderStateMixin {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final FocusNode _focusNode = FocusNode();
  late final AnimationController _animController;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..forward();

    final initialQuery = ref.read(searchQueryProvider);
    if (initialQuery.isNotEmpty) _controller.text = initialQuery;

    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    _focusNode.dispose();
    _animController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.position.pixels;
    if (currentScroll >= maxScroll * 0.8) {
      ref.read(searchNotifierProvider.notifier).loadNextPage();
    }
  }

  @override
  Widget build(BuildContext context) {
    final searchState = ref.watch(searchNotifierProvider);
    final query = ref.watch(searchQueryProvider);

    return Scaffold(
      backgroundColor: AppColors.darkAbyss,
      body: SafeArea(
        child: Column(
          children: [
            // Search bar
            FadeTransition(
              opacity: CurvedAnimation(
                parent: _animController,
                curve: const Interval(0.0, 0.5, curve: Curves.easeOut),
              ),
              child: SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(0, -0.3),
                  end: Offset.zero,
                ).animate(CurvedAnimation(
                  parent: _animController,
                  curve: const Interval(0.0, 0.5, curve: Curves.easeOutCubic),
                )),
                child: _buildSearchBar(query),
              ),
            ),

            // Content
            Expanded(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                switchInCurve: Curves.easeOutCubic,
                child: query.trim().isEmpty
                    ? _buildIdleContent()
                    : _buildSearchResults(searchState),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar(String query) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
      child: TextField(
        controller: _controller,
        focusNode: _focusNode,
        autofocus: true,
        style: GoogleFonts.dmSans(fontSize: 15, color: Colors.white),
        decoration: InputDecoration(
          hintText: 'Tìm phim, diễn viên...',
          hintStyle: GoogleFonts.dmSans(fontSize: 15, color: Colors.white30),
          prefixIcon: const Icon(Icons.search_rounded, color: AppColors.gold),
          suffixIcon: query.isNotEmpty
              ? IconButton(
                  onPressed: _clearSearch,
                  icon: const Icon(Icons.clear_rounded, color: Colors.white38),
                )
              : null,
          filled: true,
          fillColor: AppColors.darkInk,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(
              color: AppColors.gold.withValues(alpha: 0.1),
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: AppColors.gold, width: 1.5),
          ),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        ),
        textInputAction: TextInputAction.search,
        onChanged: (value) {
          ref.read(searchQueryProvider.notifier).state = value;
        },
        onSubmitted: (value) {
          if (value.trim().isNotEmpty) {
            ref.read(searchRepositoryProvider).saveSearch(value.trim());
            ref.invalidate(recentSearchesProvider);
          }
        },
      ),
    );
  }

  Widget _buildIdleContent() {
    return SingleChildScrollView(
      key: const ValueKey('idle'),
      padding: const EdgeInsets.only(bottom: 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Recent searches
          const RecentSearches(),
          const SizedBox(height: 24),

          // Popular suggestions
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Icon(Icons.local_fire_department_rounded,
                    size: 18, color: AppColors.gold),
                const SizedBox(width: 8),
                Text(
                  'Gợi ý tìm kiếm',
                  style: GoogleFonts.playfairDisplay(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                'Hành động',
                'Tình cảm',
                'Kinh dị',
                'Hoạt hình',
                'Viễn tưởng',
                'Hài hước',
                'Cổ trang',
                'Hàn Quốc',
                'Trung Quốc',
                'Nhật Bản',
              ].map((term) {
                return GestureDetector(
                  onTap: () {
                    _controller.text = term;
                    ref.read(searchQueryProvider.notifier).state = term;
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(
                      color: AppColors.darkInk,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: AppColors.gold.withValues(alpha: 0.15),
                      ),
                    ),
                    child: Text(
                      term,
                      style: GoogleFonts.dmSans(
                        fontSize: 13,
                        color: Colors.white70,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),

          const SizedBox(height: 48),

          // Search prompt illustration
          Center(
            child: Column(
              children: [
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.darkInk,
                    border: Border.all(
                      color: AppColors.gold.withValues(alpha: 0.2),
                    ),
                  ),
                  child: Icon(
                    Icons.movie_filter_rounded,
                    size: 36,
                    color: AppColors.gold.withValues(alpha: 0.5),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Khám phá phim yêu thích',
                  style: GoogleFonts.playfairDisplay(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.white70,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Tìm kiếm theo tên phim, diễn viên hoặc thể loại',
                  style: GoogleFonts.dmSans(
                    fontSize: 13,
                    color: Colors.white30,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchResults(SearchState searchState) {
    if (searchState.isLoading && searchState.results.isEmpty) {
      return _buildLoadingShimmer();
    }

    if (searchState.errorMessage != null && searchState.results.isEmpty) {
      return Center(
        key: const ValueKey('error'),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.error_outline_rounded,
                size: 48, color: AppColors.crimson.withValues(alpha: 0.6)),
            const SizedBox(height: 12),
            Text(
              'Không thể tìm kiếm',
              style: GoogleFonts.dmSans(
                  fontSize: 15, color: Colors.white60),
            ),
            const SizedBox(height: 12),
            TextButton.icon(
              onPressed: () {
                final query = ref.read(searchQueryProvider);
                ref.read(searchQueryProvider.notifier).state = '';
                Future.microtask(
                    () => ref.read(searchQueryProvider.notifier).state = query);
              },
              icon: const Icon(Icons.refresh_rounded, size: 18),
              label: const Text('Thử lại'),
              style: TextButton.styleFrom(foregroundColor: AppColors.gold),
            ),
          ],
        ),
      );
    }

    if (searchState.results.isEmpty) {
      return Center(
        key: const ValueKey('no_results'),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.search_off_rounded,
                size: 56, color: Colors.white.withValues(alpha: 0.15)),
            const SizedBox(height: 16),
            Text(
              'Không tìm thấy kết quả',
              style: GoogleFonts.playfairDisplay(
                  fontSize: 18, color: Colors.white54),
            ),
            const SizedBox(height: 6),
            Text(
              'Thử từ khóa khác nhé',
              style: GoogleFonts.dmSans(fontSize: 13, color: Colors.white30),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      key: const ValueKey('results'),
      controller: _scrollController,
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount:
          searchState.results.length + (searchState.isLoadingMore ? 1 : 0),
      itemBuilder: (context, index) {
        if (index == searchState.results.length) {
          return const Padding(
            padding: EdgeInsets.all(16),
            child: Center(
              child:
                  CircularProgressIndicator(color: AppColors.gold, strokeWidth: 2),
            ),
          );
        }

        final movie = searchState.results[index];
        return _SearchMovieCard(
          movie: movie,
          index: index,
          onTap: () => context.push('/movie/${movie.slug}'),
        );
      },
    );
  }

  Widget _buildLoadingShimmer() {
    return ListView.builder(
      key: const ValueKey('loading'),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      itemCount: 6,
      itemBuilder: (_, __) => Shimmer.fromColors(
        baseColor: AppColors.darkInk,
        highlightColor: AppColors.darkSurface,
        child: Container(
          height: 100,
          margin: const EdgeInsets.only(bottom: 12),
          decoration: BoxDecoration(
            color: AppColors.darkInk,
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
    );
  }

  void _clearSearch() {
    _controller.clear();
    ref.read(searchNotifierProvider.notifier).clearSearch();
    _focusNode.requestFocus();
    ref.invalidate(recentSearchesProvider);
  }
}

// ---------------------------------------------------------------------------
// Search result card with poster, info, and slide-in animation
// ---------------------------------------------------------------------------

class _SearchMovieCard extends StatefulWidget {
  const _SearchMovieCard({
    required this.movie,
    required this.index,
    required this.onTap,
  });

  final Movie movie;
  final int index;
  final VoidCallback onTap;

  @override
  State<_SearchMovieCard> createState() => _SearchMovieCardState();
}

class _SearchMovieCardState extends State<_SearchMovieCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    Future.delayed(Duration(milliseconds: (widget.index % 10) * 50), () {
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
    final movie = widget.movie;

    return FadeTransition(
      opacity: CurvedAnimation(parent: _controller, curve: Curves.easeOut),
      child: SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0.15, 0),
          end: Offset.zero,
        ).animate(
            CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic)),
        child: GestureDetector(
          onTap: widget.onTap,
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.darkInk,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: AppColors.gold.withValues(alpha: 0.06),
              ),
            ),
            child: Row(
              children: [
                // Poster
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: SizedBox(
                    width: 65,
                    height: 95,
                    child: CachedImage(
                      path: movie.thumbUrl ?? movie.posterUrl,
                      imageType: ImageType.small,
                      width: 65,
                      height: 95,
                    ),
                  ),
                ),

                const SizedBox(width: 12),

                // Info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        movie.displayTitle,
                        style: GoogleFonts.dmSans(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (movie.originName.isNotEmpty &&
                          movie.originName != movie.name) ...[
                        const SizedBox(height: 2),
                        Text(
                          movie.originName,
                          style: GoogleFonts.dmSans(
                              fontSize: 12, color: Colors.white38),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                      const SizedBox(height: 6),
                      // Tags row
                      Wrap(
                        spacing: 6,
                        runSpacing: 4,
                        children: [
                          if (movie.year > 0)
                            _MiniTag(label: movie.releaseYear),
                          if (movie.quality.isNotEmpty)
                            _MiniTag(
                                label: movie.quality, isAccent: true),
                          if (movie.lang.isNotEmpty)
                            _MiniTag(label: movie.lang),
                          _MiniTag(label: movie.typeLabel),
                        ],
                      ),
                      if (movie.episodeCurrent.isNotEmpty) ...[
                        const SizedBox(height: 4),
                        Text(
                          movie.episodeCurrent,
                          style: GoogleFonts.dmSans(
                            fontSize: 11,
                            color: AppColors.gold,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),

                // Rating
                if (movie.voteAverage > 0)
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      gradient: AppColors.goldGradient,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.star_rounded,
                            size: 12, color: Color(0xFF070710)),
                        const SizedBox(width: 2),
                        Text(
                          movie.voteAverage.toStringAsFixed(1),
                          style: GoogleFonts.dmSans(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: const Color(0xFF070710),
                          ),
                        ),
                      ],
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

class _MiniTag extends StatelessWidget {
  const _MiniTag({required this.label, this.isAccent = false});

  final String label;
  final bool isAccent;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: isAccent
            ? AppColors.gold.withValues(alpha: 0.15)
            : Colors.white.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        label,
        style: GoogleFonts.dmSans(
          fontSize: 10,
          fontWeight: FontWeight.w600,
          color: isAccent ? AppColors.gold : Colors.white54,
        ),
      ),
    );
  }
}
