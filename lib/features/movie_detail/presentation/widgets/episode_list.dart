import 'package:flutter/material.dart';

import 'package:cineverse/core/theme/app_colors.dart';
import 'package:cineverse/core/theme/app_typography.dart';
import 'package:cineverse/features/movie_detail/domain/entities/movie_detail_entity.dart';

/// Displays the episode list for a movie/series with server tabs and
/// episode grid. Tapping an episode calls [onEpisodeTap].
class EpisodeList extends StatefulWidget {
  const EpisodeList({
    super.key,
    required this.episodes,
    required this.onEpisodeTap,
  });

  final List<Episode> episodes;
  final void Function(EpisodeData episode, String serverName) onEpisodeTap;

  @override
  State<EpisodeList> createState() => _EpisodeListState();
}

class _EpisodeListState extends State<EpisodeList> {
  int _selectedServerIndex = 0;

  @override
  Widget build(BuildContext context) {
    if (widget.episodes.isEmpty) return const SizedBox.shrink();

    final currentServer = widget.episodes[_selectedServerIndex];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Server tabs (if multiple servers).
        if (widget.episodes.length > 1) ...[
          SizedBox(
            height: 36,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: widget.episodes.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final server = widget.episodes[index];
                final isSelected = index == _selectedServerIndex;
                return GestureDetector(
                  onTap: () => setState(() => _selectedServerIndex = index),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? AppColors.gold
                          : AppColors.darkInk,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: isSelected
                            ? AppColors.gold
                            : AppColors.gold.withValues(alpha: 0.2),
                      ),
                    ),
                    child: Text(
                      server.serverName,
                      style: AppTypography.caption(
                        color: isSelected
                            ? const Color(0xFF070710)
                            : Colors.white70,
                      ).copyWith(fontWeight: FontWeight.w600),
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 12),
        ],

        // Episode grid.
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: currentServer.serverData.map((ep) {
              return _EpisodeChip(
                episode: ep,
                onTap: () => widget.onEpisodeTap(
                  ep,
                  currentServer.serverName,
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}

class _EpisodeChip extends StatelessWidget {
  const _EpisodeChip({
    required this.episode,
    required this.onTap,
  });

  final EpisodeData episode;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Container(
          constraints: const BoxConstraints(minWidth: 48),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: AppColors.darkInk,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: AppColors.gold.withValues(alpha: 0.15),
            ),
          ),
          child: Text(
            episode.name,
            textAlign: TextAlign.center,
            style: AppTypography.bodySmall(color: Colors.white70).copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
