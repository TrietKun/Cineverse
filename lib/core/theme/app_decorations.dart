import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Reusable [BoxDecoration] constants for the cinematic design system.
class AppDecorations {
  AppDecorations._();

  /// Glassmorphism card with translucent background and subtle gold border.
  static BoxDecoration glassCard({bool isDark = true}) => BoxDecoration(
        color: (isDark ? AppColors.darkInk : Colors.white)
            .withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.gold.withValues(alpha: 0.1),
        ),
      );

  /// Deep shadow used beneath poster cards.
  static BoxDecoration posterShadow({bool isDark = true}) => BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: (isDark ? Colors.black : Colors.black26)
                .withValues(alpha: isDark ? 0.5 : 0.15),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      );

  /// Gold outline for featured / highlighted elements.
  static BoxDecoration goldBorder({double radius = 12}) => BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(
          color: AppColors.gold.withValues(alpha: 0.4),
          width: 1.5,
        ),
      );

  /// Gradient card overlay (bottom-fade for text legibility).
  static const BoxDecoration cardGradient = BoxDecoration(
    gradient: AppColors.cardOverlay,
  );

  /// Standard elevated card in dark mode.
  static BoxDecoration elevatedCard({bool isDark = true}) => BoxDecoration(
        color: isDark ? AppColors.darkSurface : Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.3 : 0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      );

  /// Subtle surface for chips / badges.
  static BoxDecoration chipDecoration({bool isDark = true}) => BoxDecoration(
        color: (isDark ? AppColors.darkInk : AppColors.lightCard)
            .withValues(alpha: 0.8),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.gold.withValues(alpha: 0.2),
        ),
      );

  /// Gold gradient badge background.
  static BoxDecoration goldBadge({double radius = 8}) => BoxDecoration(
        gradient: AppColors.goldGradient,
        borderRadius: BorderRadius.circular(radius),
      );
}
