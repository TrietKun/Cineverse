import 'package:flutter/material.dart';

import 'package:cineverse/core/theme/app_colors.dart';
import 'package:cineverse/core/theme/app_typography.dart';

/// A compact IMDb-style gold rating badge.
///
/// Shows a star icon and the numeric rating with a gold gradient background.
class GoldRatingBadge extends StatelessWidget {
  const GoldRatingBadge({
    super.key,
    required this.rating,
    this.size = GoldRatingBadgeSize.small,
  });

  /// The rating value (0-10 scale from TMDb).
  final double rating;

  /// Visual size variant.
  final GoldRatingBadgeSize size;

  @override
  Widget build(BuildContext context) {
    final isSmall = size == GoldRatingBadgeSize.small;
    final hPad = isSmall ? 8.0 : 12.0;
    final vPad = isSmall ? 4.0 : 6.0;
    final iconSize = isSmall ? 12.0 : 16.0;
    final textStyle = isSmall
        ? AppTypography.labelSmall(color: AppColors.darkVoid)
        : AppTypography.labelMedium(color: AppColors.darkVoid);

    return Container(
      padding: EdgeInsets.symmetric(horizontal: hPad, vertical: vPad),
      decoration: BoxDecoration(
        gradient: AppColors.goldGradient,
        borderRadius: BorderRadius.circular(isSmall ? 6 : 8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.star_rounded,
            size: iconSize,
            color: AppColors.darkVoid,
          ),
          SizedBox(width: isSmall ? 2 : 4),
          Text(
            rating.toStringAsFixed(1),
            style: textStyle,
          ),
        ],
      ),
    );
  }
}

/// Size variants for [GoldRatingBadge].
enum GoldRatingBadgeSize {
  /// Compact badge for cards and list tiles.
  small,

  /// Larger badge for detail screens and hero sections.
  medium,
}
