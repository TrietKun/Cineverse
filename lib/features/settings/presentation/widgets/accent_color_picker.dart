import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Inline accent color picker with three options: Gold, Red, and Teal.
///
/// The active option shows a white checkmark inside the circle and a gold
/// border ring. Each option also displays a label beneath the swatch.
class AccentColorPicker extends StatelessWidget {
  const AccentColorPicker({
    super.key,
    required this.currentColor,
    required this.onChanged,
  });

  /// Currently selected color key: "gold", "red", or "teal".
  final String currentColor;

  /// Called with the newly selected color key.
  final ValueChanged<String> onChanged;

  static const _swatches = <_SwatchData>[
    _SwatchData(key: 'gold', color: Color(0xFFC8A96E), label: 'Gold'),
    _SwatchData(key: 'red', color: Color(0xFFE50914), label: 'Red'),
    _SwatchData(key: 'teal', color: Color(0xFF11998E), label: 'Teal'),
  ];

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (int i = 0; i < _swatches.length; i++) ...[
          if (i > 0) const SizedBox(width: 28),
          _SwatchOption(
            data: _swatches[i],
            isActive: currentColor == _swatches[i].key,
            onTap: () => onChanged(_swatches[i].key),
          ),
        ],
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Internal data & widgets
// ---------------------------------------------------------------------------

class _SwatchData {
  const _SwatchData({
    required this.key,
    required this.color,
    required this.label,
  });

  final String key;
  final Color color;
  final String label;
}

class _SwatchOption extends StatelessWidget {
  const _SwatchOption({
    required this.data,
    required this.isActive,
    required this.onTap,
  });

  final _SwatchData data;
  final bool isActive;
  final VoidCallback onTap;

  static const _gold = Color(0xFFC8A96E);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Swatch circle
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: isActive ? _gold : Colors.transparent,
                width: 2.5,
              ),
            ),
            padding: const EdgeInsets.all(2),
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: data.color,
              ),
              child: isActive
                  ? const Icon(
                      Icons.check_rounded,
                      size: 16,
                      color: Colors.white,
                    )
                  : null,
            ),
          ),

          const SizedBox(height: 6),

          // Label
          Text(
            data.label,
            style: GoogleFonts.dmSans(
              fontSize: 11,
              fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
              color: isActive
                  ? Colors.white.withValues(alpha: 0.85)
                  : Colors.white.withValues(alpha: 0.45),
            ),
          ),
        ],
      ),
    );
  }
}
