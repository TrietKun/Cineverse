import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Font size adjustment widget with a live preview, decrement / increment
/// buttons flanking a Slider, and a current-value readout.
///
/// Range: 11 pt - 19 pt (8 divisions).
class FontSizeSlider extends StatelessWidget {
  const FontSizeSlider({
    super.key,
    required this.value,
    required this.onChanged,
  });

  /// Current font size (11 - 19).
  final double value;

  /// Called when the slider or buttons change the value.
  final ValueChanged<double> onChanged;

  static const _gold = Color(0xFFC8A96E);
  static const _min = 11.0;
  static const _max = 19.0;
  static const _step = 1.0;

  void _decrement() {
    final next = (value - _step).clamp(_min, _max);
    onChanged(next);
  }

  void _increment() {
    final next = (value + _step).clamp(_min, _max);
    onChanged(next);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        // -- Live preview --
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.04),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            'Phim hay nh\u1EA5t n\u0103m 2024',
            style: GoogleFonts.dmSans(
              fontSize: value,
              fontWeight: FontWeight.w500,
              color: Colors.white.withValues(alpha: 0.85),
            ),
          ),
        ),

        const SizedBox(height: 14),

        // -- Controls row --
        Row(
          children: [
            // Small A (decrement)
            _SizeButton(
              label: 'A',
              fontSize: 12,
              onTap: _decrement,
            ),

            // Slider
            Expanded(
              child: SliderTheme(
                data: SliderThemeData(
                  activeTrackColor: _gold,
                  inactiveTrackColor: _gold.withValues(alpha: 0.15),
                  thumbColor: _gold,
                  overlayColor: _gold.withValues(alpha: 0.12),
                  trackHeight: 3,
                  thumbShape:
                      const RoundSliderThumbShape(enabledThumbRadius: 7),
                ),
                child: Slider(
                  value: value,
                  min: _min,
                  max: _max,
                  divisions: (_max - _min) ~/ _step,
                  onChanged: onChanged,
                ),
              ),
            ),

            // Large A (increment)
            _SizeButton(
              label: 'A',
              fontSize: 20,
              onTap: _increment,
            ),

            const SizedBox(width: 8),

            // Current value readout
            SizedBox(
              width: 32,
              child: Text(
                value.round().toString(),
                textAlign: TextAlign.center,
                style: GoogleFonts.dmSans(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: _gold,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Internal widgets
// ---------------------------------------------------------------------------

class _SizeButton extends StatelessWidget {
  const _SizeButton({
    required this.label,
    required this.fontSize,
    required this.onTap,
  });

  final String label;
  final double fontSize;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 36,
        height: 36,
        child: Center(
          child: Text(
            label,
            style: GoogleFonts.dmSans(
              fontSize: fontSize,
              fontWeight: FontWeight.w700,
              color: Colors.white.withValues(alpha: 0.60),
            ),
          ),
        ),
      ),
    );
  }
}
