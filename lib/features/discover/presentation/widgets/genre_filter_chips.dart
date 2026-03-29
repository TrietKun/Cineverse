import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shimmer/shimmer.dart';

import 'package:cineverse/core/theme/app_colors.dart';
import 'package:cineverse/features/discover/presentation/providers/discover_provider.dart';
import 'package:cineverse/shared/widgets/genre_chip.dart';

class GenreFilterChips extends ConsumerWidget {
  const GenreFilterChips({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final genresAsync = ref.watch(discoverGenresProvider);
    final selectedFilter = ref.watch(discoverFilterProvider);
    final selectedSlug = selectedFilter.categorySlug;

    return genresAsync.when(
      loading: () => SizedBox(
        height: 38,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          itemCount: 6,
          separatorBuilder: (_, __) => const SizedBox(width: 8),
          itemBuilder: (_, __) => Shimmer.fromColors(
            baseColor: AppColors.darkInk,
            highlightColor: AppColors.darkSurface,
            child: Container(
              width: 70,
              height: 38,
              decoration: BoxDecoration(
                color: AppColors.darkInk,
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ),
        ),
      ),
      error: (_, __) => const SizedBox(height: 38),
      data: (genres) => SizedBox(
        height: 38,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          itemCount: genres.length,
          separatorBuilder: (_, __) => const SizedBox(width: 8),
          itemBuilder: (context, index) {
            final genre = genres[index];
            final isSelected = selectedSlug == genre.slug;
            return GenreChip(
              label: genre.name,
              isSelected: isSelected,
              onTap: () {
                ref.read(discoverFilterProvider.notifier).setCategorySlug(
                      isSelected ? null : genre.slug,
                    );
              },
            );
          },
        ),
      ),
    );
  }
}
