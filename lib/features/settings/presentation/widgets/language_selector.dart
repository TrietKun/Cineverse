import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:cineverse/shared/providers/theme_provider.dart';

/// Language selection widget displaying available locales with flag icons
/// and language names.
///
/// Each option is a radio-style list tile that highlights the currently
/// active locale.
class LanguageSelector extends StatelessWidget {
  const LanguageSelector({
    super.key,
    required this.currentLocale,
    required this.onChanged,
  });

  /// The currently selected locale.
  final AppLocale currentLocale;

  /// Called when the user picks a different locale.
  final ValueChanged<AppLocale> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: AppLocale.values.map((locale) {
        return _LanguageOption(
          locale: locale,
          isSelected: locale == currentLocale,
          onTap: () => onChanged(locale),
        );
      }).toList(),
    );
  }
}

// ---------------------------------------------------------------------------
// Internal widgets
// ---------------------------------------------------------------------------

class _LanguageOption extends StatelessWidget {
  const _LanguageOption({
    required this.locale,
    required this.isSelected,
    required this.onTap,
  });

  final AppLocale locale;
  final bool isSelected;
  final VoidCallback onTap;

  /// Returns a flag emoji for the locale code.
  String get _flag {
    switch (locale) {
      case AppLocale.english:
        return '\u{1F1FA}\u{1F1F8}'; // US flag
      case AppLocale.vietnamese:
        return '\u{1F1FB}\u{1F1F3}'; // Vietnam flag
    }
  }

  /// Returns the native language name.
  String get _nativeName {
    switch (locale) {
      case AppLocale.english:
        return 'English';
      case AppLocale.vietnamese:
        return 'Ti\u1EBFng Vi\u1EC7t';
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    const accentColor = Color(0xFFE50914);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: isSelected
              ? accentColor.withValues(alpha: 0.08)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected
                ? accentColor.withValues(alpha: 0.4)
                : isDark
                    ? Colors.white10
                    : Colors.black.withValues(alpha: 0.06),
          ),
        ),
        child: Row(
          children: [
            // Flag
            Text(
              _flag,
              style: const TextStyle(fontSize: 24),
            ),
            const SizedBox(width: 16),

            // Language name
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _nativeName,
                    style: GoogleFonts.libreFranklin(
                      fontSize: 15,
                      fontWeight: isSelected
                          ? FontWeight.w700
                          : FontWeight.w500,
                      color: isDark ? Colors.white : Colors.black87,
                    ),
                  ),
                  Text(
                    locale.label,
                    style: GoogleFonts.libreFranklin(
                      fontSize: 12,
                      color: isDark ? Colors.white38 : Colors.black38,
                    ),
                  ),
                ],
              ),
            ),

            // Selection indicator
            if (isSelected)
              const Icon(
                Icons.check_circle_rounded,
                color: accentColor,
                size: 22,
              )
            else
              Icon(
                Icons.radio_button_unchecked_rounded,
                color: isDark ? Colors.white24 : Colors.black26,
                size: 22,
              ),
          ],
        ),
      ),
    );
  }
}
