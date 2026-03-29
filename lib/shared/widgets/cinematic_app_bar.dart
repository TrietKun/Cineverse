import 'dart:ui';

import 'package:flutter/material.dart';

import 'package:cineverse/core/theme/app_colors.dart';
import 'package:cineverse/core/theme/app_typography.dart';

/// A transparent, collapsing-style app bar with glass-effect action buttons.
///
/// - Circular glass back button on the left.
/// - Optional share button on the right.
/// - Title text fades in as the user scrolls and the bar becomes opaque.
class CinematicAppBar extends StatelessWidget {
  const CinematicAppBar({
    super.key,
    this.title,
    this.scrollOffset = 0.0,
    this.onBack,
    this.onShare,
    this.collapseThreshold = 200.0,
  });

  /// Title text that fades in when scrolled past [collapseThreshold].
  final String? title;

  /// Current scroll offset used to compute opacity.
  final double scrollOffset;

  /// Called when the back button is tapped. Defaults to Navigator.pop.
  final VoidCallback? onBack;

  /// When non-null, a share button is shown on the right.
  final VoidCallback? onShare;

  /// Scroll offset at which the title is fully visible and the bar is opaque.
  final double collapseThreshold;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final progress =
        (scrollOffset / collapseThreshold).clamp(0.0, 1.0);
    final bgColor = isDark
        ? AppColors.darkAbyss.withValues(alpha: progress * 0.95)
        : AppColors.lightBg.withValues(alpha: progress * 0.95);
    final textColor = isDark ? Colors.white : AppColors.lightInk;

    return Container(
      color: bgColor,
      child: SafeArea(
        bottom: false,
        child: SizedBox(
          height: 56,
          child: Row(
            children: [
              const SizedBox(width: 8),
              // Glass back button
              _GlassCircleButton(
                icon: Icons.arrow_back_ios_new_rounded,
                onTap: onBack ?? () => Navigator.of(context).pop(),
              ),
              const SizedBox(width: 12),
              // Title with fade-in
              Expanded(
                child: Opacity(
                  opacity: progress,
                  child: Text(
                    title ?? '',
                    style: AppTypography.titleSmall(color: textColor),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
              if (onShare != null) ...[
                _GlassCircleButton(
                  icon: Icons.share_outlined,
                  onTap: onShare!,
                ),
                const SizedBox(width: 8),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _GlassCircleButton extends StatelessWidget {
  const _GlassCircleButton({
    required this.icon,
    required this.onTap,
  });

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: ClipOval(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
          child: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.3),
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.1),
              ),
            ),
            child: Icon(
              icon,
              size: 18,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
