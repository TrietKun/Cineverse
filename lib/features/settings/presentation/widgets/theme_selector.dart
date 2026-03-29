import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// A three-option selector for Dark / Light / System theme modes.
///
/// Renders as a row of selectable cards, each with an icon and label
/// that visually previews the theme.
class ThemeSelector extends StatelessWidget {
  const ThemeSelector({
    super.key,
    required this.currentMode,
    required this.onChanged,
  });

  /// The currently active theme mode.
  final ThemeMode currentMode;

  /// Called when the user selects a different theme mode.
  final ValueChanged<ThemeMode> onChanged;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Row(
      children: [
        _ThemeOption(
          label: 'Light',
          icon: Icons.light_mode_rounded,
          isSelected: currentMode == ThemeMode.light,
          isDark: isDark,
          previewColors: const _ThemePreviewColors(
            background: Color(0xFFF5F5F7),
            surface: Colors.white,
            text: Color(0xFF0A0A0F),
          ),
          onTap: () => onChanged(ThemeMode.light),
        ),
        const SizedBox(width: 12),
        _ThemeOption(
          label: 'Dark',
          icon: Icons.dark_mode_rounded,
          isSelected: currentMode == ThemeMode.dark,
          isDark: isDark,
          previewColors: const _ThemePreviewColors(
            background: Color(0xFF0A0A0F),
            surface: Color(0xFF1C1C2E),
            text: Colors.white,
          ),
          onTap: () => onChanged(ThemeMode.dark),
        ),
        const SizedBox(width: 12),
        _ThemeOption(
          label: 'System',
          icon: Icons.settings_brightness_rounded,
          isSelected: currentMode == ThemeMode.system,
          isDark: isDark,
          previewColors: _ThemePreviewColors(
            background: isDark
                ? const Color(0xFF0A0A0F)
                : const Color(0xFFF5F5F7),
            surface: isDark ? const Color(0xFF1C1C2E) : Colors.white,
            text: isDark ? Colors.white : const Color(0xFF0A0A0F),
          ),
          onTap: () => onChanged(ThemeMode.system),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Internal widgets
// ---------------------------------------------------------------------------

class _ThemePreviewColors {
  final Color background;
  final Color surface;
  final Color text;

  const _ThemePreviewColors({
    required this.background,
    required this.surface,
    required this.text,
  });
}

class _ThemeOption extends StatelessWidget {
  const _ThemeOption({
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.isDark,
    required this.previewColors,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool isSelected;
  final bool isDark;
  final _ThemePreviewColors previewColors;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    const accentColor = Color(0xFFE50914);

    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            color: isSelected
                ? accentColor.withValues(alpha: 0.1)
                : isDark
                    ? const Color(0xFF1C1C2E)
                    : Colors.grey.shade100,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isSelected ? accentColor : Colors.transparent,
              width: 2,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Preview mini card
              Container(
                width: 40,
                height: 28,
                decoration: BoxDecoration(
                  color: previewColors.background,
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(
                    color: isDark
                        ? Colors.white10
                        : Colors.black.withValues(alpha: 0.06),
                  ),
                ),
                child: Center(
                  child: Container(
                    width: 24,
                    height: 12,
                    decoration: BoxDecoration(
                      color: previewColors.surface,
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Icon(
                icon,
                size: 20,
                color: isSelected
                    ? accentColor
                    : isDark
                        ? Colors.white54
                        : Colors.black45,
              ),
              const SizedBox(height: 4),
              Text(
                label,
                style: GoogleFonts.libreFranklin(
                  fontSize: 12,
                  fontWeight:
                      isSelected ? FontWeight.w700 : FontWeight.w500,
                  color: isSelected
                      ? accentColor
                      : isDark
                          ? Colors.white70
                          : Colors.black54,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
