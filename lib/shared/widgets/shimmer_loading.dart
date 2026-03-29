import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

// ---------------------------------------------------------------------------
// Base shimmer box
// ---------------------------------------------------------------------------

/// A simple rectangular shimmer placeholder.
///
/// Used as a building block for the higher-level shimmer composites below.
class ShimmerBox extends StatelessWidget {
  const ShimmerBox({
    super.key,
    this.width,
    this.height,
    this.borderRadius,
  });

  final double? width;
  final double? height;
  final BorderRadius? borderRadius;

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Shimmer.fromColors(
      baseColor: isDark ? const Color(0xFF1C1C2E) : Colors.grey.shade300,
      highlightColor:
          isDark ? const Color(0xFF2A2A3E) : Colors.grey.shade100,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF1C1C2E) : Colors.grey.shade300,
          borderRadius: borderRadius ?? BorderRadius.circular(8),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Movie card shimmer (poster sized)
// ---------------------------------------------------------------------------

/// Shimmer placeholder matching the dimensions of a [MovieCard].
class MovieCardShimmer extends StatelessWidget {
  const MovieCardShimmer({
    super.key,
    this.width = 130,
    this.showText = false,
  });

  /// Width of the card. Height is calculated at a 3:2 aspect ratio for the
  /// poster area.
  final double width;

  /// When `true`, text shimmer lines are rendered below the poster area
  /// (matching the detailed variant of MovieCard).
  final bool showText;

  @override
  Widget build(BuildContext context) {
    final double posterHeight = width * 1.5;

    return SizedBox(
      width: width,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          ShimmerBox(
            width: width,
            height: posterHeight,
            borderRadius: BorderRadius.circular(12),
          ),
          if (showText) ...[
            const SizedBox(height: 8),
            ShimmerBox(
              width: width * 0.8,
              height: 14,
              borderRadius: BorderRadius.circular(4),
            ),
            const SizedBox(height: 4),
            ShimmerBox(
              width: width * 0.5,
              height: 12,
              borderRadius: BorderRadius.circular(4),
            ),
          ],
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Movie list shimmer (horizontal scrollable row)
// ---------------------------------------------------------------------------

/// Shimmer placeholder matching a [MovieHorizontalList] section.
class MovieListShimmer extends StatelessWidget {
  const MovieListShimmer({
    super.key,
    this.itemCount = 5,
    this.cardWidth = 130,
    this.showTitle = true,
    this.showText = false,
  });

  final int itemCount;
  final double cardWidth;

  /// Whether to show a shimmer line for the section title.
  final bool showTitle;

  /// Whether each card shimmer includes text lines.
  final bool showText;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (showTitle)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: ShimmerBox(
              width: 140,
              height: 20,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
        if (showTitle) const SizedBox(height: 12),
        SizedBox(
          height: showText ? cardWidth * 1.5 + 40 : cardWidth * 1.5,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            physics: const NeverScrollableScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: itemCount,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (_, __) => MovieCardShimmer(
              width: cardWidth,
              showText: showText,
            ),
          ),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Movie detail page shimmer
// ---------------------------------------------------------------------------

/// Full-page shimmer skeleton matching the movie detail screen layout.
class MovieDetailShimmer extends StatelessWidget {
  const MovieDetailShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;

    return SingleChildScrollView(
      physics: const NeverScrollableScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Backdrop
          ShimmerBox(
            width: screenWidth,
            height: screenWidth * 0.56,
            borderRadius: BorderRadius.zero,
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title
                ShimmerBox(
                  width: screenWidth * 0.7,
                  height: 24,
                  borderRadius: BorderRadius.circular(4),
                ),
                const SizedBox(height: 8),
                // Subtitle (year, runtime, rating)
                ShimmerBox(
                  width: screenWidth * 0.5,
                  height: 16,
                  borderRadius: BorderRadius.circular(4),
                ),
                const SizedBox(height: 16),
                // Genre chips row
                Row(
                  children: List.generate(
                    3,
                    (i) => Padding(
                      padding: EdgeInsets.only(right: i < 2 ? 8 : 0),
                      child: ShimmerBox(
                        width: 70,
                        height: 28,
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                // Overview lines
                ...List.generate(
                  4,
                  (i) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: ShimmerBox(
                      width: i == 3 ? screenWidth * 0.4 : screenWidth - 32,
                      height: 14,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                // Cast section title
                ShimmerBox(
                  width: 100,
                  height: 18,
                  borderRadius: BorderRadius.circular(4),
                ),
                const SizedBox(height: 12),
                // Cast avatars
                SizedBox(
                  height: 100,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: 5,
                    separatorBuilder: (_, __) =>
                        const SizedBox(width: 12),
                    itemBuilder: (_, __) => Column(
                      children: [
                        ShimmerBox(
                          width: 64,
                          height: 64,
                          borderRadius: BorderRadius.circular(32),
                        ),
                        const SizedBox(height: 6),
                        const ShimmerBox(
                          width: 56,
                          height: 10,
                        ),
                      ],
                    ),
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

// ---------------------------------------------------------------------------
// Movie grid shimmer
// ---------------------------------------------------------------------------

/// Grid of shimmer card placeholders.
class MovieGridShimmer extends StatelessWidget {
  const MovieGridShimmer({
    super.key,
    this.crossAxisCount = 3,
    this.itemCount = 9,
    this.showText = true,
  });

  final int crossAxisCount;
  final int itemCount;

  /// Whether each card shows text shimmer lines below the poster.
  final bool showText;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        childAspectRatio: showText ? 0.55 : 0.67,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: itemCount,
      itemBuilder: (_, __) => const _GridCardShimmer(),
    );
  }
}

class _GridCardShimmer extends StatelessWidget {
  const _GridCardShimmer();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: ShimmerBox(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        const SizedBox(height: 6),
        const ShimmerBox(
          height: 14,
          borderRadius: BorderRadius.zero,
        ),
        const SizedBox(height: 4),
        ShimmerBox(
          width: 50,
          height: 12,
          borderRadius: BorderRadius.circular(4),
        ),
      ],
    );
  }
}
