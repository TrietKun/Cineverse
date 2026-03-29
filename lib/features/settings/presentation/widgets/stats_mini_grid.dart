import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Compact 3-column statistics grid showing movies watched, total hours,
/// and average rating.
///
/// Columns are separated by thin vertical gold-tinted dividers.
class StatsMiniGrid extends StatelessWidget {
  const StatsMiniGrid({
    super.key,
    required this.moviesCount,
    required this.totalHours,
    required this.avgRating,
  });

  /// Number of movies the user has watched.
  final int moviesCount;

  /// Total hours spent watching. Displayed as "X days" when >= 24.
  final double totalHours;

  /// Average rating across all rated movies (shown with 1 decimal).
  final double avgRating;

  String _formatHours() {
    if (totalHours >= 24) {
      final days = (totalHours / 24).toStringAsFixed(1);
      return '$days days';
    }
    return '${totalHours.toStringAsFixed(1)}h';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(12),
      ),
      child: IntrinsicHeight(
        child: Row(
          children: [
            Expanded(
              child: _StatColumn(
                value: moviesCount.toString(),
                label: 'Watched',
              ),
            ),
            _GoldDivider(),
            Expanded(
              child: _StatColumn(
                value: _formatHours(),
                label: 'Total Time',
              ),
            ),
            _GoldDivider(),
            Expanded(
              child: _StatColumn(
                value: avgRating.toStringAsFixed(1),
                label: 'Avg Rating',
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Internal widgets
// ---------------------------------------------------------------------------

class _StatColumn extends StatelessWidget {
  const _StatColumn({
    required this.value,
    required this.label,
  });

  final String value;
  final String label;

  static const _gold = Color(0xFFC8A96E);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          value,
          style: GoogleFonts.dmSans(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: _gold,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: GoogleFonts.dmSans(
            fontSize: 10,
            color: Colors.white.withValues(alpha: 0.50),
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}

class _GoldDivider extends StatelessWidget {
  static const _gold = Color(0xFFC8A96E);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 0.5,
      margin: const EdgeInsets.symmetric(vertical: 4),
      color: _gold.withValues(alpha: 0.10),
    );
  }
}
