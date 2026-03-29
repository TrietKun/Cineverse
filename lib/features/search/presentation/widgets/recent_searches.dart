import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:cineverse/core/l10n/app_localizations.dart';
import 'package:cineverse/core/theme/app_colors.dart';
import 'package:cineverse/core/theme/app_typography.dart';
import 'package:cineverse/features/search/presentation/providers/search_provider.dart';

/// Displays a list of recent search queries stored locally.
///
/// Each item can be tapped to re-execute the search, or dismissed via the
/// trailing delete icon. A "Clear All" button removes all history.
class RecentSearches extends ConsumerWidget {
  const RecentSearches({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final recentAsync = ref.watch(recentSearchesProvider);
    final colors = AppColors.dark;

    return recentAsync.when(
      loading: () => const SizedBox.shrink(),
      error: (_, __) => const SizedBox.shrink(),
      data: (searches) {
        if (searches.isEmpty) return const SizedBox.shrink();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header row
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    AppLocalizations.of(context).recentSearches,
                    style:
                        AppTypography.titleSmall(color: colors.textPrimary),
                  ),
                  TextButton(
                    onPressed: () => _clearAll(ref),
                    child: Text(
                      AppLocalizations.of(context).clearAll,
                      style: AppTypography.labelSmall(
                        color: AppColors.primaryAccent,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Search items
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: searches.length,
              itemBuilder: (context, index) {
                final query = searches[index];
                return _RecentSearchItem(
                  query: query,
                  onTap: () => _searchQuery(ref, query),
                  onDelete: () => _removeQuery(ref, query),
                );
              },
            ),
          ],
        );
      },
    );
  }

  void _searchQuery(WidgetRef ref, String query) {
    ref.read(searchQueryProvider.notifier).state = query;
  }

  void _removeQuery(WidgetRef ref, String query) async {
    final repository = ref.read(searchRepositoryProvider);
    await repository.removeSearch(query);
    ref.invalidate(recentSearchesProvider);
  }

  void _clearAll(WidgetRef ref) async {
    final repository = ref.read(searchRepositoryProvider);
    await repository.clearHistory();
    ref.invalidate(recentSearchesProvider);
  }
}

// ---------------------------------------------------------------------------
// Single recent search item
// ---------------------------------------------------------------------------

class _RecentSearchItem extends StatelessWidget {
  const _RecentSearchItem({
    required this.query,
    required this.onTap,
    required this.onDelete,
  });

  final String query;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.dark;

    return Dismissible(
      key: ValueKey(query),
      direction: DismissDirection.endToStart,
      onDismissed: (_) => onDelete(),
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 16),
        color: AppColors.error.withValues(alpha: 0.2),
        child: const Icon(Icons.delete_outline, color: AppColors.error),
      ),
      child: ListTile(
        onTap: onTap,
        leading: Icon(
          Icons.history_rounded,
          color: colors.iconDefault,
          size: 20,
        ),
        title: Text(
          query,
          style: AppTypography.bodyMedium(color: colors.textPrimary),
        ),
        trailing: IconButton(
          onPressed: onDelete,
          icon: Icon(
            Icons.close_rounded,
            color: colors.iconDefault,
            size: 18,
          ),
          visualDensity: VisualDensity.compact,
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16),
        dense: true,
      ),
    );
  }
}
