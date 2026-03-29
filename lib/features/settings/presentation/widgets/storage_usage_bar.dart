import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Storage usage display with a gradient progress bar and cache-clear actions.
///
/// Shows a gold-to-teal linear progress indicator, a "used / total" label,
/// and three rows for clearing image cache, movie data cache, and all caches.
class StorageUsageBar extends StatelessWidget {
  const StorageUsageBar({
    super.key,
    required this.usedMB,
    required this.totalMB,
    required this.onClearImages,
    required this.onClearData,
    required this.onClearAll,
  });

  /// Megabytes currently used.
  final double usedMB;

  /// Total available megabytes.
  final double totalMB;

  /// Clear the image cache.
  final VoidCallback onClearImages;

  /// Clear the movie data cache.
  final VoidCallback onClearData;

  /// Clear all caches.
  final VoidCallback onClearAll;

  static const _gold = Color(0xFFC8A96E);
  static const _teal = Color(0xFF11998E);
  String _formatSize(double mb) {
    if (mb >= 1024) {
      return '${(mb / 1024).toStringAsFixed(1)} GB';
    }
    return '${mb.round()} MB';
  }

  @override
  Widget build(BuildContext context) {
    final fraction = totalMB > 0 ? (usedMB / totalMB).clamp(0.0, 1.0) : 0.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        // -- Progress bar --
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: SizedBox(
            height: 6,
            child: LayoutBuilder(
              builder: (context, constraints) {
                return Stack(
                  children: [
                    // Track
                    Container(
                      width: constraints.maxWidth,
                      color: Colors.white.withValues(alpha: 0.08),
                    ),
                    // Fill with gradient
                    Container(
                      width: constraints.maxWidth * fraction,
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          colors: [_gold, _teal],
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),

        const SizedBox(height: 8),

        // -- Usage label --
        Text(
          '${_formatSize(usedMB)} / ${_formatSize(totalMB)}',
          style: GoogleFonts.dmSans(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: Colors.white.withValues(alpha: 0.60),
          ),
        ),

        const SizedBox(height: 14),

        // -- Cache rows --
        _CacheRow(
          label: 'Image cache',
          icon: Icons.image_outlined,
          onClear: onClearImages,
        ),
        const SizedBox(height: 6),
        _CacheRow(
          label: 'Movie data cache',
          icon: Icons.storage_outlined,
          onClear: onClearData,
        ),
        const SizedBox(height: 6),
        _CacheRow(
          label: 'Clear all',
          icon: Icons.delete_sweep_outlined,
          onClear: onClearAll,
          isDestructive: true,
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Internal widgets
// ---------------------------------------------------------------------------

class _CacheRow extends StatelessWidget {
  const _CacheRow({
    required this.label,
    required this.icon,
    required this.onClear,
    this.isDestructive = false,
  });

  final String label;
  final IconData icon;
  final VoidCallback onClear;
  final bool isDestructive;

  static const _crimson = Color(0xFFE50914);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          icon,
          size: 16,
          color: Colors.white.withValues(alpha: 0.40),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            label,
            style: GoogleFonts.dmSans(
              fontSize: 13,
              color: Colors.white.withValues(alpha: 0.60),
            ),
          ),
        ),
        TextButton(
          onPressed: onClear,
          style: TextButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            minimumSize: Size.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          child: Text(
            'Clear',
            style: GoogleFonts.dmSans(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: _crimson,
            ),
          ),
        ),
      ],
    );
  }
}
