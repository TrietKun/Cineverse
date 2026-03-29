import 'package:flutter/material.dart';

import 'package:cineverse/core/theme/app_colors.dart';
import 'package:cineverse/core/theme/app_typography.dart';

/// Displays a list of actor names as chips.
///
/// OPhim provides actors as plain strings (no photos or IDs),
/// so this is a simple chip-based layout.
class CastList extends StatelessWidget {
  const CastList({
    super.key,
    required this.actors,
  });

  final List<String> actors;

  @override
  Widget build(BuildContext context) {
    if (actors.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Text(
          'No cast information available.',
          style: AppTypography.bodySmall(color: Colors.white38),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: actors.map((actor) {
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.darkInk,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: AppColors.gold.withValues(alpha: 0.2),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.person_rounded,
                  size: 14,
                  color: AppColors.gold.withValues(alpha: 0.6),
                ),
                const SizedBox(width: 6),
                Text(
                  actor,
                  style: AppTypography.bodySmall(color: Colors.white70),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}
