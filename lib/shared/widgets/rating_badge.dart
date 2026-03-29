import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// A compact badge that displays a movie rating with a star icon.
///
/// Uses the IMDb-style gold background (#F5C518) for instant recognition.
class RatingBadge extends StatelessWidget {
  const RatingBadge({
    super.key,
    required this.rating,
    this.size = RatingBadgeSize.medium,
  });

  /// The numeric rating value (typically 0-10 from TMDb).
  final double rating;

  /// Controls the overall size of the badge.
  final RatingBadgeSize size;

  static const Color _goldColor = Color(0xFFF5C518);

  @override
  Widget build(BuildContext context) {
    final double fontSize;
    final double iconSize;
    final EdgeInsets padding;

    switch (size) {
      case RatingBadgeSize.small:
        fontSize = 10;
        iconSize = 10;
        padding = const EdgeInsets.symmetric(horizontal: 4, vertical: 2);
      case RatingBadgeSize.medium:
        fontSize = 12;
        iconSize = 12;
        padding = const EdgeInsets.symmetric(horizontal: 6, vertical: 3);
      case RatingBadgeSize.large:
        fontSize = 14;
        iconSize = 14;
        padding = const EdgeInsets.symmetric(horizontal: 8, vertical: 4);
    }

    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: _goldColor,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.star_rounded,
            color: Colors.black87,
            size: iconSize,
          ),
          const SizedBox(width: 2),
          Text(
            rating.toStringAsFixed(1),
            style: GoogleFonts.libreFranklin(
              fontSize: fontSize,
              fontWeight: FontWeight.w700,
              color: Colors.black87,
              height: 1.2,
            ),
          ),
        ],
      ),
    );
  }
}

/// Controls the visual size of a [RatingBadge].
enum RatingBadgeSize {
  small,
  medium,
  large,
}
