import 'package:flutter/material.dart';

import 'package:cineverse/core/theme/app_colors.dart';

/// Renders [text] with a gradient shader applied.
///
/// Defaults to the gold gradient from the design system.
class GradientText extends StatelessWidget {
  const GradientText(
    this.text, {
    super.key,
    required this.style,
    this.gradient = AppColors.goldGradient,
    this.textAlign,
  });

  /// The text content.
  final String text;

  /// Base text style (font, size, weight).
  final TextStyle style;

  /// Gradient to apply. Defaults to [AppColors.goldGradient].
  final Gradient gradient;

  /// Text alignment.
  final TextAlign? textAlign;

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      blendMode: BlendMode.srcIn,
      shaderCallback: (bounds) => gradient.createShader(
        Rect.fromLTWH(0, 0, bounds.width, bounds.height),
      ),
      child: Text(
        text,
        style: style,
        textAlign: textAlign,
      ),
    );
  }
}
