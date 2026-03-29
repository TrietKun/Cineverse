import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Horizontal scrollable chip picker for video quality selection.
///
/// Options: Auto, 360p, 480p, 720p, 1080p, 4K.
/// Active chip has gold border and tinted background; inactive chips use
/// a subtle white border.
class VideoQualityPicker extends StatelessWidget {
  const VideoQualityPicker({
    super.key,
    required this.currentQuality,
    required this.onChanged,
  });

  /// The currently selected quality label (e.g. "Auto", "720p").
  final String currentQuality;

  /// Called with the newly selected quality label.
  final ValueChanged<String> onChanged;

  static const _options = ['Auto', '360p', '480p', '720p', '1080p', '4K'];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (int i = 0; i < _options.length; i++) ...[
            if (i > 0) const SizedBox(width: 8),
            _QualityChip(
              label: _options[i],
              isActive: currentQuality == _options[i],
              onTap: () => onChanged(_options[i]),
            ),
          ],
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Internal widgets
// ---------------------------------------------------------------------------

class _QualityChip extends StatelessWidget {
  const _QualityChip({
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  final String label;
  final bool isActive;
  final VoidCallback onTap;

  static const _gold = Color(0xFFC8A96E);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isActive ? _gold.withValues(alpha: 0.15) : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isActive ? _gold : Colors.white.withValues(alpha: 0.10),
            width: isActive ? 1.0 : 0.5,
          ),
        ),
        child: Text(
          label,
          style: GoogleFonts.dmSans(
            fontSize: 13,
            fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
            color: isActive ? _gold : Colors.white.withValues(alpha: 0.50),
          ),
        ),
      ),
    );
  }
}
