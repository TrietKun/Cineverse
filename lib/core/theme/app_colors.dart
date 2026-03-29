import 'package:flutter/material.dart';

/// Cinematic color palette for CineVerse.
///
/// Static constants for direct use, plus [AppColorScheme] instances
/// accessible via [AppColors.dark] and [AppColors.light].
class AppColors {
  AppColors._();

  // ---------------------------------------------------------------------------
  // Dark Theme Palette
  // ---------------------------------------------------------------------------

  /// Deepest background -- void behind everything.
  static const Color darkVoid = Color(0xFF070710);

  /// Primary screen background.
  static const Color darkAbyss = Color(0xFF0F0F1E);

  /// Card / container background.
  static const Color darkInk = Color(0xFF1C1C2E);

  /// Elevated card / surface.
  static const Color darkSurface = Color(0xFF252538);

  /// Divider / separator lines.
  static const Color darkDivider = Color(0xFF2E2E45);

  // ---------------------------------------------------------------------------
  // Light Theme Palette
  // ---------------------------------------------------------------------------

  static const Color lightBg = Color(0xFFF5F5F7);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightCard = Color(0xFFF0F0F5);
  static const Color lightInk = Color(0xFF0A0A1F);

  // ---------------------------------------------------------------------------
  // Accent Colors
  // ---------------------------------------------------------------------------

  /// Primary accent -- cinematic gold.
  static const Color gold = Color(0xFFC8A96E);

  /// Lighter gold for highlights.
  static const Color goldLight = Color(0xFFE8C88A);

  /// Darker gold for pressed states.
  static const Color goldDark = Color(0xFFA07840);

  /// IMDb-style vivid gold.
  static const Color imdbGold = Color(0xFFF5C518);

  /// CTA / Netflix-style crimson.
  static const Color crimson = Color(0xFFE50914);

  /// Teal accent.
  static const Color teal = Color(0xFF11998E);

  /// Darker teal for pressed / depth.
  static const Color tealDark = Color(0xFF0A5C58);

  // ---------------------------------------------------------------------------
  // Semantic Colors
  // ---------------------------------------------------------------------------

  static const Color success = Color(0xFF27AE60);
  static const Color warning = Color(0xFFF39C12);
  static const Color error = Color(0xFFE74C3C);

  // ---------------------------------------------------------------------------
  // Shared legacy accessors (kept for backward-compat)
  // ---------------------------------------------------------------------------

  /// Netflix-style red used as the primary brand accent.
  static const Color primaryAccent = crimson;

  /// IMDb-style gold used as the secondary accent (ratings, badges).
  static const Color secondaryAccent = imdbGold;

  // ---------------------------------------------------------------------------
  // Gradients
  // ---------------------------------------------------------------------------

  /// Left-to-right hero scrim for text legibility over posters.
  static const LinearGradient heroGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [Color(0xE5070710), Colors.transparent],
  );

  /// Poster glow -- purple to teal.
  static const LinearGradient posterGlow = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF2D1B69), Color(0xFF11998E)],
  );

  /// Gold gradient for badges & labels.
  static const LinearGradient goldGradient = LinearGradient(
    colors: [Color(0xFFC8A96E), Color(0xFFA07840)],
  );

  /// Bottom-fade overlay for cards.
  static const LinearGradient cardOverlay = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Colors.transparent, Color(0xF5070710)],
  );

  // ---------------------------------------------------------------------------
  // AppColorScheme instances
  // ---------------------------------------------------------------------------

  static const AppColorScheme dark = AppColorScheme(
    background: darkAbyss,
    surface: darkInk,
    card: darkSurface,
    primaryAccent: gold,
    secondaryAccent: teal,
    textPrimary: Color(0xFFFFFFFF),
    textSecondary: Color(0xFFA0A0B0),
    divider: darkDivider,
    shimmerBase: darkInk,
    shimmerHighlight: darkSurface,
    iconDefault: Color(0xFFA0A0B0),
    success: success,
    warning: warning,
    error: error,
    scrim: Color(0xCC000000),
    brightness: Brightness.dark,
  );

  static const AppColorScheme light = AppColorScheme(
    background: lightBg,
    surface: lightSurface,
    card: lightCard,
    primaryAccent: gold,
    secondaryAccent: teal,
    textPrimary: lightInk,
    textSecondary: Color(0xFF5A5A6E),
    divider: Color(0xFFE0E0E5),
    shimmerBase: Color(0xFFE0E0E5),
    shimmerHighlight: lightBg,
    iconDefault: Color(0xFF5A5A6E),
    success: success,
    warning: warning,
    error: error,
    scrim: Color(0x66000000),
    brightness: Brightness.light,
  );
}

/// A complete color scheme for one brightness variant.
class AppColorScheme {
  final Color background;
  final Color surface;
  final Color card;
  final Color primaryAccent;
  final Color secondaryAccent;
  final Color textPrimary;
  final Color textSecondary;
  final Color divider;
  final Color shimmerBase;
  final Color shimmerHighlight;
  final Color iconDefault;
  final Color success;
  final Color warning;
  final Color error;
  final Color scrim;
  final Brightness brightness;

  const AppColorScheme({
    required this.background,
    required this.surface,
    required this.card,
    required this.primaryAccent,
    required this.secondaryAccent,
    required this.textPrimary,
    required this.textSecondary,
    required this.divider,
    required this.shimmerBase,
    required this.shimmerHighlight,
    required this.iconDefault,
    required this.success,
    required this.warning,
    required this.error,
    required this.scrim,
    required this.brightness,
  });
}
