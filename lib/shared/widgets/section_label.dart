import 'package:flutter/material.dart';

import 'package:cineverse/core/theme/app_colors.dart';

/// A small uppercase section header used above [SettingsCard] groups.
///
/// Rendered in DM Sans 10px, gold colour, with 2px letter-spacing.
class SectionLabel extends StatelessWidget {
  const SectionLabel({
    super.key,
    required this.text,
    this.padding,
  });

  /// The section title (will be uppercased automatically).
  final String text;

  /// Custom padding override. Defaults to left 4, bottom 6.
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:
          padding ?? const EdgeInsets.only(left: 4, bottom: 6),
      child: Text(
        text.toUpperCase(),
        style: const TextStyle(
          fontFamily: 'DM Sans',
          fontSize: 10,
          fontWeight: FontWeight.w600,
          letterSpacing: 2,
          color: AppColors.gold,
        ),
      ),
    );
  }
}
