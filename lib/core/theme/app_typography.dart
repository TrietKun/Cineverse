import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

/// Typography scale for CineVerse.
///
/// - **Playfair Display** is used for headings (display, title).
/// - **DM Sans** is used for body text, labels, and captions.
class AppTypography {
  AppTypography._();

  // ---------------------------------------------------------------------------
  // Display styles (Playfair Display)
  // ---------------------------------------------------------------------------

  static TextStyle displayLarge({Color? color}) =>
      GoogleFonts.playfairDisplay(
        fontSize: 36,
        fontWeight: FontWeight.w900,
        letterSpacing: -0.5,
        height: 1.1,
        color: color,
      );

  static TextStyle displayMedium({Color? color}) =>
      GoogleFonts.playfairDisplay(
        fontSize: 28,
        fontWeight: FontWeight.w900,
        height: 1.15,
        color: color,
      );

  static TextStyle displaySmall({Color? color}) =>
      GoogleFonts.playfairDisplay(
        fontSize: 24,
        fontWeight: FontWeight.w800,
        height: 1.2,
        color: color,
      );

  // ---------------------------------------------------------------------------
  // Headline styles (Playfair Display)
  // ---------------------------------------------------------------------------

  static TextStyle headlineLarge({Color? color}) =>
      GoogleFonts.playfairDisplay(
        fontSize: 32,
        fontWeight: FontWeight.w700,
        height: 1.15,
        color: color,
      );

  static TextStyle headlineMedium({Color? color}) =>
      GoogleFonts.playfairDisplay(
        fontSize: 26,
        fontWeight: FontWeight.w700,
        height: 1.2,
        color: color,
      );

  static TextStyle headlineSmall({Color? color}) =>
      GoogleFonts.playfairDisplay(
        fontSize: 22,
        fontWeight: FontWeight.w700,
        height: 1.25,
        color: color,
      );

  // ---------------------------------------------------------------------------
  // Title styles (Playfair Display)
  // ---------------------------------------------------------------------------

  static TextStyle titleLarge({Color? color}) =>
      GoogleFonts.playfairDisplay(
        fontSize: 22,
        fontWeight: FontWeight.w700,
        color: color,
      );

  static TextStyle titleMedium({Color? color}) =>
      GoogleFonts.playfairDisplay(
        fontSize: 18,
        fontWeight: FontWeight.w700,
        color: color,
      );

  static TextStyle titleSmall({Color? color}) =>
      GoogleFonts.playfairDisplay(
        fontSize: 14,
        fontWeight: FontWeight.w700,
        color: color,
      );

  // ---------------------------------------------------------------------------
  // Body styles (DM Sans)
  // ---------------------------------------------------------------------------

  static TextStyle bodyLarge({Color? color}) => GoogleFonts.dmSans(
        fontSize: 15,
        fontWeight: FontWeight.w400,
        height: 1.7,
        color: color,
      );

  static TextStyle bodyMedium({Color? color}) => GoogleFonts.dmSans(
        fontSize: 13,
        fontWeight: FontWeight.w400,
        height: 1.6,
        color: color,
      );

  static TextStyle bodySmall({Color? color}) => GoogleFonts.dmSans(
        fontSize: 11,
        fontWeight: FontWeight.w400,
        color: color,
      );

  // ---------------------------------------------------------------------------
  // Label styles (DM Sans)
  // ---------------------------------------------------------------------------

  static TextStyle labelLarge({Color? color}) => GoogleFonts.dmSans(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.1,
        color: color,
      );

  static TextStyle labelMedium({Color? color}) => GoogleFonts.dmSans(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.5,
        color: color,
      );

  static TextStyle labelSmall({Color? color}) => GoogleFonts.dmSans(
        fontSize: 10,
        fontWeight: FontWeight.w500,
        letterSpacing: 1.5,
        color: color,
      );

  // ---------------------------------------------------------------------------
  // Special styles
  // ---------------------------------------------------------------------------

  /// Uppercase gold tracking label (e.g. "NOW PLAYING").
  static TextStyle goldLabel({Color? color}) => GoogleFonts.dmSans(
        fontSize: 11,
        fontWeight: FontWeight.w500,
        letterSpacing: 3.0,
        color: color ?? AppColors.gold,
      );

  /// Tiny caption text.
  static TextStyle caption({Color? color}) => GoogleFonts.dmSans(
        fontSize: 10,
        fontWeight: FontWeight.w400,
        letterSpacing: 0.4,
        height: 1.4,
        color: color,
      );

  // ---------------------------------------------------------------------------
  // Helper: build a full TextTheme for ThemeData
  // ---------------------------------------------------------------------------

  static TextTheme textTheme({
    required Color primaryColor,
    required Color secondaryColor,
  }) {
    return TextTheme(
      displayLarge: displayLarge(color: primaryColor),
      displayMedium: displayMedium(color: primaryColor),
      displaySmall: displaySmall(color: primaryColor),
      headlineLarge: headlineLarge(color: primaryColor),
      headlineMedium: headlineMedium(color: primaryColor),
      headlineSmall: headlineSmall(color: primaryColor),
      titleLarge: titleLarge(color: primaryColor),
      titleMedium: titleMedium(color: primaryColor),
      titleSmall: titleSmall(color: primaryColor),
      bodyLarge: bodyLarge(color: primaryColor),
      bodyMedium: bodyMedium(color: primaryColor),
      bodySmall: bodySmall(color: secondaryColor),
      labelLarge: labelLarge(color: primaryColor),
      labelMedium: labelMedium(color: secondaryColor),
      labelSmall: labelSmall(color: secondaryColor),
    );
  }
}
