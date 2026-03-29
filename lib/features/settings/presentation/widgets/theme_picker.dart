import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Three-option horizontal theme picker (Dark / Light / Auto).
///
/// Each option shows a color preview rectangle, an icon, and a label.
/// The active option has a gold border and subtle gold background tint.
/// Uses [AnimatedContainer] for smooth 200 ms transitions.
class ThemePicker extends StatelessWidget {
  const ThemePicker({
    super.key,
    required this.currentMode,
    required this.onChanged,
  });

  /// The currently selected theme mode.
  final ThemeMode currentMode;

  /// Callback fired when the user taps a different option.
  final ValueChanged<ThemeMode> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _ThemeCard(
          label: 'Dark',
          icon: Icons.dark_mode_rounded,
          mode: ThemeMode.dark,
          isActive: currentMode == ThemeMode.dark,
          onTap: () => onChanged(ThemeMode.dark),
          previewBuilder: (size) => Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              color: const Color(0xFF070710),
              borderRadius: BorderRadius.circular(6),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.10),
                width: 0.5,
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),
        _ThemeCard(
          label: 'Light',
          icon: Icons.light_mode_rounded,
          mode: ThemeMode.light,
          isActive: currentMode == ThemeMode.light,
          onTap: () => onChanged(ThemeMode.light),
          previewBuilder: (size) => Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              color: const Color(0xFFF5F5F7),
              borderRadius: BorderRadius.circular(6),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.10),
                width: 0.5,
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),
        _ThemeCard(
          label: 'Auto',
          icon: Icons.brightness_auto_rounded,
          mode: ThemeMode.system,
          isActive: currentMode == ThemeMode.system,
          onTap: () => onChanged(ThemeMode.system),
          previewBuilder: (size) => Container(
            width: size,
            height: size,
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(6),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.10),
                width: 0.5,
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Container(color: const Color(0xFF070710)),
                ),
                Expanded(
                  child: Container(color: const Color(0xFFF5F5F7)),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Internal widgets
// ---------------------------------------------------------------------------

class _ThemeCard extends StatelessWidget {
  const _ThemeCard({
    required this.label,
    required this.icon,
    required this.mode,
    required this.isActive,
    required this.onTap,
    required this.previewBuilder,
  });

  final String label;
  final IconData icon;
  final ThemeMode mode;
  final bool isActive;
  final VoidCallback onTap;

  /// Builds the color preview rect; receives the desired square size.
  final Widget Function(double size) previewBuilder;

  static const _gold = Color(0xFFC8A96E);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeInOut,
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            color: isActive
                ? _gold.withValues(alpha: 0.08)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isActive
                  ? _gold
                  : Colors.white.withValues(alpha: 0.10),
              width: isActive ? 1.5 : 0.5,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              previewBuilder(36),
              const SizedBox(height: 10),
              Icon(
                icon,
                size: 18,
                color: isActive
                    ? _gold
                    : Colors.white.withValues(alpha: 0.45),
              ),
              const SizedBox(height: 4),
              Text(
                label,
                style: GoogleFonts.dmSans(
                  fontSize: 11,
                  fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
                  color: isActive
                      ? _gold
                      : Colors.white.withValues(alpha: 0.50),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
