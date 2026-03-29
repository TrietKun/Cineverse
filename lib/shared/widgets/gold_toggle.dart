import 'package:flutter/material.dart';

import 'package:cineverse/core/theme/app_colors.dart';

/// A compact animated toggle switch styled with the CineVerse cinematic gold
/// theme.
///
/// - ON  : gold background (#C8A96E), white thumb aligned right.
/// - OFF : translucent white background, white thumb aligned left.
class GoldToggle extends StatelessWidget {
  const GoldToggle({
    super.key,
    required this.value,
    required this.onChanged,
  });

  /// Current on/off state.
  final bool value;

  /// Called when the user taps the toggle.
  final ValueChanged<bool> onChanged;

  static const double _width = 42.0;
  static const double _height = 24.0;
  static const double _thumbSize = 18.0;
  static const double _thumbPadding = (_height - _thumbSize) / 2;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onChanged(!value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOut,
        width: _width,
        height: _height,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(_height / 2),
          color: value
              ? AppColors.gold
              : Colors.white.withValues(alpha: 0.15),
        ),
        child: AnimatedAlign(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeInOut,
          alignment: value ? Alignment.centerRight : Alignment.centerLeft,
          child: Container(
            width: _thumbSize,
            height: _thumbSize,
            margin: const EdgeInsets.all(_thumbPadding),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
