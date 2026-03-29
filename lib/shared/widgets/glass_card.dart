import 'dart:ui';

import 'package:flutter/material.dart';

import 'package:cineverse/core/theme/app_colors.dart';

/// A frosted-glass card with backdrop blur, translucent fill, and a subtle
/// gold border.
///
/// Wrap any content to give it the cinematic glassmorphism treatment.
class GlassCard extends StatelessWidget {
  const GlassCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.borderRadius = 16.0,
    this.blur = 20.0,
  });

  /// Content inside the glass card.
  final Widget child;

  /// Inner padding.
  final EdgeInsetsGeometry padding;

  /// Corner radius.
  final double borderRadius;

  /// Backdrop blur sigma.
  final double blur;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark
        ? AppColors.darkInk.withValues(alpha: 0.6)
        : Colors.white.withValues(alpha: 0.6);
    final borderColor = AppColors.gold.withValues(alpha: 0.1);

    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(borderRadius),
            border: Border.all(color: borderColor),
          ),
          child: child,
        ),
      ),
    );
  }
}
