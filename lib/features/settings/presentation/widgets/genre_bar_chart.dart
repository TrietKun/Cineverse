import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Animated horizontal bar chart showing the user's top genre percentages.
///
/// Each row displays a genre name, an animated bar with a genre-specific color,
/// and the percentage value. The bars animate from zero width to their target
/// width over 800 ms with an ease-out curve.
class GenreBarChart extends StatefulWidget {
  const GenreBarChart({
    super.key,
    required this.genrePercentages,
  });

  /// Map of genre name to percentage (0-100).
  /// Only the first 4 entries are rendered.
  final Map<String, double> genrePercentages;

  @override
  State<GenreBarChart> createState() => _GenreBarChartState();
}

class _GenreBarChartState extends State<GenreBarChart> {
  bool _animate = false;

  static const _genreColors = <String, Color>{
    'Sci-Fi': Color(0xFF11998E),
    'Science Fiction': Color(0xFF11998E),
    'Drama': Color(0xFFC8A96E),
    'Action': Color(0xFFE50914),
    'Horror': Color(0xFF7F77DD),
  };

  static const _defaultBarColor = Color(0xFFC8A96E);

  @override
  void initState() {
    super.initState();
    // Trigger the animation after the first frame so the bars grow in.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) setState(() => _animate = true);
    });
  }

  Color _colorForGenre(String genre) {
    return _genreColors[genre] ?? _defaultBarColor;
  }

  @override
  Widget build(BuildContext context) {
    final entries = widget.genrePercentages.entries.take(4).toList();

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (int i = 0; i < entries.length; i++) ...[
          if (i > 0) const SizedBox(height: 10),
          _GenreRow(
            genre: entries[i].key,
            percentage: entries[i].value,
            color: _colorForGenre(entries[i].key),
            animate: _animate,
          ),
        ],
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Internal widgets
// ---------------------------------------------------------------------------

class _GenreRow extends StatelessWidget {
  const _GenreRow({
    required this.genre,
    required this.percentage,
    required this.color,
    required this.animate,
  });

  final String genre;
  final double percentage;
  final Color color;
  final bool animate;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Genre label — fixed width for alignment.
        SizedBox(
          width: 56,
          child: Text(
            genre,
            style: GoogleFonts.dmSans(
              fontSize: 11,
              color: Colors.white.withValues(alpha: 0.70),
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        const SizedBox(width: 8),

        // Animated bar.
        Expanded(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final targetWidth =
                  (percentage / 100).clamp(0.0, 1.0) * constraints.maxWidth;
              return Align(
                alignment: Alignment.centerLeft,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 800),
                  curve: Curves.easeOut,
                  height: 6,
                  width: animate ? targetWidth : 0,
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
              );
            },
          ),
        ),

        const SizedBox(width: 8),

        // Percentage label.
        SizedBox(
          width: 36,
          child: Text(
            '${percentage.toStringAsFixed(0)}%',
            textAlign: TextAlign.right,
            style: GoogleFonts.dmSans(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: Colors.white.withValues(alpha: 0.60),
            ),
          ),
        ),
      ],
    );
  }
}
