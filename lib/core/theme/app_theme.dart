import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'app_colors.dart';
import 'app_typography.dart';

/// Provides fully configured [ThemeData] for dark and light modes.
class AppTheme {
  AppTheme._();

  // ---------------------------------------------------------------------------
  // Public API
  // ---------------------------------------------------------------------------

  static ThemeData get darkTheme => _buildTheme(AppColors.dark);
  static ThemeData get lightTheme => _buildTheme(AppColors.light);

  // ---------------------------------------------------------------------------
  // Builder
  // ---------------------------------------------------------------------------

  static ThemeData _buildTheme(AppColorScheme colors) {
    final bool isDark = colors.brightness == Brightness.dark;

    final textTheme = AppTypography.textTheme(
      primaryColor: colors.textPrimary,
      secondaryColor: colors.textSecondary,
    );

    final colorScheme = ColorScheme(
      brightness: colors.brightness,
      primary: colors.primaryAccent,
      onPrimary: isDark ? AppColors.darkVoid : Colors.white,
      secondary: colors.secondaryAccent,
      onSecondary: Colors.white,
      error: colors.error,
      onError: Colors.white,
      surface: colors.surface,
      onSurface: colors.textPrimary,
      surfaceContainerHighest: colors.card,
      scrim: colors.scrim,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: colors.brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colors.background,
      textTheme: textTheme,

      // ------------------------------------------------------------------
      // AppBar -- transparent, cinematic
      // ------------------------------------------------------------------
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        foregroundColor: colors.textPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: AppTypography.titleLarge(color: colors.textPrimary),
        iconTheme: IconThemeData(color: colors.textPrimary),
        systemOverlayStyle: isDark
            ? SystemUiOverlayStyle.light
            : SystemUiOverlayStyle.dark,
      ),

      // ------------------------------------------------------------------
      // Bottom Navigation Bar
      // ------------------------------------------------------------------
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: isDark ? AppColors.darkAbyss : colors.surface,
        selectedItemColor: AppColors.gold,
        unselectedItemColor: colors.textSecondary,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
        selectedLabelStyle: AppTypography.labelSmall(color: AppColors.gold),
        unselectedLabelStyle:
            AppTypography.labelSmall(color: colors.textSecondary),
        showUnselectedLabels: true,
      ),

      // ------------------------------------------------------------------
      // Navigation Bar (Material 3)
      // ------------------------------------------------------------------
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: isDark ? AppColors.darkAbyss : colors.surface,
        indicatorColor: AppColors.gold.withValues(alpha: 0.15),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const IconThemeData(color: AppColors.gold);
          }
          return IconThemeData(color: colors.textSecondary);
        }),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return AppTypography.labelSmall(color: AppColors.gold);
          }
          return AppTypography.labelSmall(color: colors.textSecondary);
        }),
        elevation: 0,
        surfaceTintColor: Colors.transparent,
      ),

      // ------------------------------------------------------------------
      // Card
      // ------------------------------------------------------------------
      cardTheme: CardThemeData(
        color: colors.card,
        elevation: isDark ? 0 : 1,
        shadowColor: isDark ? Colors.transparent : Colors.black12,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        margin: EdgeInsets.zero,
      ),

      // ------------------------------------------------------------------
      // Elevated Button
      // ------------------------------------------------------------------
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.gold,
          foregroundColor: AppColors.darkVoid,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: AppTypography.labelLarge(color: AppColors.darkVoid),
        ),
      ),

      // ------------------------------------------------------------------
      // Text Button
      // ------------------------------------------------------------------
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.gold,
          textStyle: AppTypography.labelLarge(color: AppColors.gold),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),

      // ------------------------------------------------------------------
      // Outlined Button
      // ------------------------------------------------------------------
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.gold,
          side: const BorderSide(color: AppColors.gold),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: AppTypography.labelLarge(color: AppColors.gold),
        ),
      ),

      // ------------------------------------------------------------------
      // Icon Button
      // ------------------------------------------------------------------
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          foregroundColor: colors.textPrimary,
        ),
      ),

      // ------------------------------------------------------------------
      // Input Decoration (TextField)
      // ------------------------------------------------------------------
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colors.surface,
        hintStyle: AppTypography.bodyMedium(color: colors.textSecondary),
        labelStyle: AppTypography.bodyMedium(color: colors.textSecondary),
        prefixIconColor: colors.textSecondary,
        suffixIconColor: colors.textSecondary,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colors.divider),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colors.divider),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.gold, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colors.error),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colors.error, width: 2),
        ),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),

      // ------------------------------------------------------------------
      // Chip
      // ------------------------------------------------------------------
      chipTheme: ChipThemeData(
        backgroundColor: colors.surface,
        selectedColor: AppColors.gold.withValues(alpha: 0.15),
        labelStyle: AppTypography.labelMedium(color: colors.textPrimary),
        secondaryLabelStyle:
            AppTypography.labelMedium(color: AppColors.gold),
        side: BorderSide(color: colors.divider),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      ),

      // ------------------------------------------------------------------
      // Bottom Sheet
      // ------------------------------------------------------------------
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: colors.surface,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        dragHandleColor: colors.textSecondary.withValues(alpha: 0.4),
        showDragHandle: true,
      ),

      // ------------------------------------------------------------------
      // Dialog
      // ------------------------------------------------------------------
      dialogTheme: DialogThemeData(
        backgroundColor: colors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        titleTextStyle:
            AppTypography.titleLarge(color: colors.textPrimary),
        contentTextStyle:
            AppTypography.bodyMedium(color: colors.textSecondary),
      ),

      // ------------------------------------------------------------------
      // Divider
      // ------------------------------------------------------------------
      dividerTheme: DividerThemeData(
        color: colors.divider,
        thickness: 0.5,
        space: 0,
      ),

      // ------------------------------------------------------------------
      // Tab Bar
      // ------------------------------------------------------------------
      tabBarTheme: TabBarThemeData(
        labelColor: AppColors.gold,
        unselectedLabelColor: colors.textSecondary,
        indicatorColor: AppColors.gold,
        labelStyle: AppTypography.labelLarge(color: AppColors.gold),
        unselectedLabelStyle:
            AppTypography.labelLarge(color: colors.textSecondary),
        indicatorSize: TabBarIndicatorSize.label,
        dividerColor: Colors.transparent,
      ),

      // ------------------------------------------------------------------
      // Snackbar
      // ------------------------------------------------------------------
      snackBarTheme: SnackBarThemeData(
        backgroundColor: isDark ? colors.card : colors.textPrimary,
        contentTextStyle: AppTypography.bodyMedium(
          color: isDark ? colors.textPrimary : colors.background,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        behavior: SnackBarBehavior.floating,
      ),

      // ------------------------------------------------------------------
      // Progress Indicator
      // ------------------------------------------------------------------
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: AppColors.gold,
        linearTrackColor: colors.divider,
        circularTrackColor: colors.divider,
      ),

      // ------------------------------------------------------------------
      // Switch
      // ------------------------------------------------------------------
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return AppColors.gold;
          }
          return colors.textSecondary;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return AppColors.gold.withValues(alpha: 0.3);
          }
          return colors.divider;
        }),
      ),

      // ------------------------------------------------------------------
      // Splash / Highlight
      // ------------------------------------------------------------------
      splashColor: AppColors.gold.withValues(alpha: 0.08),
      highlightColor: AppColors.gold.withValues(alpha: 0.04),
    );
  }
}
