import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import 'package:cineverse/core/l10n/app_localizations.dart';
import 'package:cineverse/features/auth/presentation/providers/auth_provider.dart';
import 'package:cineverse/features/watchlist/domain/entities/watchlist_entity.dart';
import 'package:cineverse/features/watchlist/presentation/providers/watchlist_provider.dart';
import 'package:cineverse/features/watchlist/presentation/widgets/watchlist_item_card.dart';
import 'package:cineverse/shared/widgets/animated_list_item.dart';
import 'package:cineverse/shared/widgets/error_view.dart';

/// Cinematic watchlist page with gold accents, swipe-to-remove,
/// list/grid toggle, and premium empty state.
class WatchlistPage extends HookConsumerWidget {
  const WatchlistPage({super.key});

  static const _gold = Color(0xFFC8A96E);
  static const _crimson = Color(0xFFE50914);
  static const _darkAbyss = Color(0xFF0F0F1E);
  static const _darkInk = Color(0xFF1C1C2E);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isGridMode = useState(false);
    final watchlistState = ref.watch(watchlistProvider);
    final isLoggedIn = ref.watch(isLoggedInProvider);
    final itemCount = watchlistState.maybeWhen(
      data: (items) => items.length,
      orElse: () => 0,
    );

    final l10n = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: _darkAbyss,
      appBar: AppBar(
        backgroundColor: _darkAbyss,
        surfaceTintColor: Colors.transparent,
        title: Row(
          children: [
            Text(
              'MY WATCHLIST',
              style: GoogleFonts.playfairDisplay(
                fontWeight: FontWeight.bold,
                color: Colors.white,
                fontSize: 18,
                letterSpacing: 1.5,
              ),
            ),
            if (itemCount > 0) ...[
              const SizedBox(width: 10),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                decoration: BoxDecoration(
                  color: _gold,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  itemCount.toString(),
                  style: GoogleFonts.dmSans(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ],
        ),
        centerTitle: false,
        actions: [
          IconButton(
            onPressed: () => isGridMode.value = !isGridMode.value,
            icon: AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              transitionBuilder: (child, animation) {
                return ScaleTransition(scale: animation, child: child);
              },
              child: Icon(
                isGridMode.value
                    ? Icons.view_list_rounded
                    : Icons.grid_view_rounded,
                key: ValueKey(isGridMode.value),
                color: _gold,
              ),
            ),
            tooltip: isGridMode.value
                ? l10n.switchToListView
                : l10n.switchToGridView,
          ),
        ],
      ),
      body: RefreshIndicator(
        color: _gold,
        onRefresh: () async {
          await ref.read(watchlistProvider.notifier).loadWatchlist();
        },
        child: watchlistState.when(
          loading: () => const Center(
            child: CircularProgressIndicator(color: _gold),
          ),
          error: (error, _) => ErrorView(
            message: error.toString(),
            title: l10n.failedToLoadWatchlist,
            onRetry: () =>
                ref.read(watchlistProvider.notifier).loadWatchlist(),
          ),
          data: (items) {
            if (items.isEmpty) {
              return _buildEmptyState(context);
            }
            return AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: isGridMode.value
                  ? _buildGridView(context, ref, items)
                  : _buildListView(context, ref, items),
            );
          },
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Empty State
  // ---------------------------------------------------------------------------

  Widget _buildEmptyState(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: SizedBox(
            height: constraints.maxHeight,
            child: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    PulseAnimation(
                      duration: const Duration(milliseconds: 2000),
                      minScale: 0.95,
                      maxScale: 1.05,
                      child: Container(
                        width: 120,
                        height: 120,
                        decoration: BoxDecoration(
                          color: _darkInk.withValues(alpha: 0.6),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: _gold.withValues(alpha: 0.2),
                            width: 1,
                          ),
                        ),
                        child: Icon(
                          Icons.movie_creation_outlined,
                          size: 56,
                          color: _gold.withValues(alpha: 0.5),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    FadeSlideAnimation(
                      delay: const Duration(milliseconds: 200),
                      child: Text(
                        'Your watchlist is empty',
                        style: GoogleFonts.playfairDisplay(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(height: 8),
                    FadeSlideAnimation(
                      delay: const Duration(milliseconds: 350),
                      child: Text(
                        'Start exploring movies and add them to your watchlist',
                        style: GoogleFonts.dmSans(
                          fontSize: 14,
                          color: Colors.white38,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(height: 24),
                    FadeSlideAnimation(
                      delay: const Duration(milliseconds: 500),
                      child: OutlinedButton.icon(
                        onPressed: () {},
                        icon: Icon(Icons.explore_outlined,
                            size: 18, color: _gold),
                        label: Text(
                          AppLocalizations.of(context).browseMovies,
                          style: GoogleFonts.dmSans(
                            fontWeight: FontWeight.w600,
                            color: _gold,
                          ),
                        ),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: _gold,
                          side: const BorderSide(color: _gold),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 24, vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  // ---------------------------------------------------------------------------
  // List View
  // ---------------------------------------------------------------------------

  Widget _buildListView(
    BuildContext context,
    WidgetRef ref,
    List<WatchlistItem> items,
  ) {
    return ListView.builder(
      key: const ValueKey('list'),
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return StaggeredAnimationBuilder(
          index: index,
          baseDelay: const Duration(milliseconds: 60),
          duration: const Duration(milliseconds: 350),
          offset: 24.0,
          child: Dismissible(
            key: ValueKey(item.slug),
            direction: DismissDirection.endToStart,
            background: _buildDismissBackground(),
            confirmDismiss: (_) => _confirmRemoval(context, item.title),
            onDismissed: (_) {
              ref.read(watchlistProvider.notifier).toggleWatchlist(item);
            },
            movementDuration: const Duration(milliseconds: 250),
            child: WatchlistItemCard(
              item: item,
              isGridMode: false,
              onTap: () => _onMovieTap(context, item.slug),
              onRemove: () => _removeItem(context, ref, item),
            ),
          ),
        );
      },
    );
  }

  // ---------------------------------------------------------------------------
  // Grid View
  // ---------------------------------------------------------------------------

  Widget _buildGridView(
    BuildContext context,
    WidgetRef ref,
    List<WatchlistItem> items,
  ) {
    return GridView.builder(
      key: const ValueKey('grid'),
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.55,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return StaggeredAnimationBuilder(
          index: index,
          baseDelay: const Duration(milliseconds: 60),
          duration: const Duration(milliseconds: 350),
          offset: 24.0,
          child: WatchlistItemCard(
            key: ValueKey(item.slug),
            item: item,
            isGridMode: true,
            onTap: () => _onMovieTap(context, item.slug),
            onRemove: () => _removeItem(context, ref, item),
          ),
        );
      },
    );
  }

  // ---------------------------------------------------------------------------
  // Dismiss background (crimson with trash icon)
  // ---------------------------------------------------------------------------

  Widget _buildDismissBackground() {
    return Container(
      alignment: Alignment.centerRight,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      padding: const EdgeInsets.only(right: 24),
      decoration: BoxDecoration(
        color: _crimson,
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Icon(
        Icons.delete_outline_rounded,
        color: Colors.white,
        size: 28,
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Confirmation and actions
  // ---------------------------------------------------------------------------

  Future<bool> _confirmRemoval(BuildContext context, String title) async {
    final l10n = AppLocalizations.of(context);
    final result = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: _darkInk,
        title: Text(
          l10n.removeFromWatchlistTitle,
          style: GoogleFonts.playfairDisplay(color: Colors.white),
        ),
        content: Text(
          l10n.removeFromWatchlistConfirm(title),
          style: GoogleFonts.dmSans(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(
              l10n.cancel,
              style: GoogleFonts.dmSans(color: Colors.white54),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: TextButton.styleFrom(foregroundColor: _crimson),
            child: Text(
              l10n.remove,
              style: GoogleFonts.dmSans(color: _crimson),
            ),
          ),
        ],
      ),
    );
    return result ?? false;
  }

  void _removeItem(
    BuildContext context,
    WidgetRef ref,
    WatchlistItem item,
  ) {
    ref.read(watchlistProvider.notifier).toggleWatchlist(item);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          AppLocalizations.of(context).removedFromWatchlistMessage(item.title),
        ),
        duration: const Duration(seconds: 2),
        action: SnackBarAction(
          label: AppLocalizations.of(context).undo,
          onPressed: () {
            ref.read(watchlistProvider.notifier).toggleWatchlist(item);
          },
        ),
      ),
    );
  }

  void _onMovieTap(BuildContext context, String slug) {
    context.push('/movie/$slug');
  }
}
