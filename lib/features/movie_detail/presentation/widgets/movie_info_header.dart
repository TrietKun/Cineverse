import 'package:flutter/material.dart';

import 'package:cineverse/core/theme/app_colors.dart';
import 'package:cineverse/core/theme/app_typography.dart';
import 'package:cineverse/features/movie_detail/domain/entities/movie_detail_entity.dart';

/// Displays the movie title, origin name, categories, meta info, and stats.
class MovieInfoHeader extends StatelessWidget {
  const MovieInfoHeader({
    super.key,
    required this.movie,
  });

  final MovieDetail movie;

  String _formatVoteCount(int count) {
    if (count >= 1000) {
      return '${(count / 1000).toStringAsFixed(1)}k';
    }
    return count.toString();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Title.
        Text(
          movie.displayTitle,
          style: AppTypography.displayMedium(color: Colors.white),
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
        ),

        // Origin name (if different).
        if (movie.originName.isNotEmpty && movie.originName != movie.name) ...[
          const SizedBox(height: 6),
          Text(
            movie.originName,
            style: AppTypography.bodyMedium(
              color: Colors.white54,
            ).copyWith(fontStyle: FontStyle.italic),
          ),
        ],

        const SizedBox(height: 14),

        // Category chips with gold borders.
        if (movie.categories.isNotEmpty) ...[
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: movie.categories.map((category) {
              return Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: AppColors.gold.withValues(alpha: 0.5),
                    width: 1,
                  ),
                ),
                child: Text(
                  category.name,
                  style: AppTypography.caption(
                    color: AppColors.gold,
                  ).copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: 11,
                    letterSpacing: 0.5,
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 14),
        ],

        // Meta row: year, time, quality, lang, status.
        Wrap(
          spacing: 0,
          runSpacing: 4,
          children: [
            if (movie.releaseYear.isNotEmpty) ...[
              _MetaItem(
                icon: Icons.calendar_today_rounded,
                label: movie.releaseYear,
              ),
              const _MetaDot(),
            ],
            if (movie.time.isNotEmpty) ...[
              _MetaItem(
                icon: Icons.access_time_rounded,
                label: movie.time,
              ),
              const _MetaDot(),
            ],
            if (movie.quality.isNotEmpty) ...[
              _MetaItem(
                icon: Icons.hd_rounded,
                label: movie.quality,
              ),
              const _MetaDot(),
            ],
            if (movie.lang.isNotEmpty)
              _MetaItem(
                icon: Icons.subtitles_rounded,
                label: movie.lang,
              ),
          ],
        ),

        // Episode info.
        if (movie.episodeCurrent.isNotEmpty) ...[
          const SizedBox(height: 8),
          Row(
            children: [
              Icon(Icons.playlist_play_rounded,
                  size: 16, color: AppColors.gold),
              const SizedBox(width: 4),
              Text(
                movie.episodeCurrent,
                style: AppTypography.bodySmall(color: AppColors.gold),
              ),
              if (movie.episodeTotal.isNotEmpty) ...[
                Text(
                  ' / ${movie.episodeTotal} tập',
                  style: AppTypography.bodySmall(color: Colors.white38),
                ),
              ],
            ],
          ),
        ],

        // Country info.
        if (movie.countries.isNotEmpty) ...[
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.public_rounded,
                  size: 14, color: Colors.white38),
              const SizedBox(width: 4),
              Flexible(
                child: Text(
                  movie.countries.map((c) => c.name).join(', '),
                  style: AppTypography.bodySmall(color: Colors.white54),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ],

        const SizedBox(height: 18),

        // Glass-style stats card.
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
          decoration: BoxDecoration(
            color: AppColors.darkInk.withValues(alpha: 0.6),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: AppColors.gold.withValues(alpha: 0.1),
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: _StatColumn(
                  value: movie.voteAverage.toStringAsFixed(1),
                  label: 'RATING',
                  icon: Icons.star_rounded,
                  iconColor: AppColors.gold,
                ),
              ),
              Container(
                width: 1,
                height: 36,
                color: AppColors.gold.withValues(alpha: 0.15),
              ),
              Expanded(
                child: _StatColumn(
                  value: _formatVoteCount(movie.voteCount),
                  label: 'VOTES',
                ),
              ),
              Container(
                width: 1,
                height: 36,
                color: AppColors.gold.withValues(alpha: 0.15),
              ),
              Expanded(
                child: _StatColumn(
                  value: movie.statusLabel,
                  label: 'STATUS',
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _StatColumn extends StatelessWidget {
  const _StatColumn({
    required this.value,
    required this.label,
    this.icon,
    this.iconColor,
  });

  final String value;
  final String label;
  final IconData? icon;
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 16, color: iconColor ?? AppColors.gold),
              const SizedBox(width: 4),
            ],
            Flexible(
              child: Text(
                value,
                style: AppTypography.titleMedium(color: Colors.white)
                    .copyWith(fontSize: 16),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: AppTypography.caption(
            color: Colors.white38,
          ).copyWith(
            fontSize: 9,
            fontWeight: FontWeight.w600,
            letterSpacing: 1.5,
          ),
        ),
      ],
    );
  }
}

class _MetaItem extends StatelessWidget {
  const _MetaItem({
    required this.icon,
    required this.label,
  });

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 13, color: Colors.white38),
        const SizedBox(width: 4),
        Text(
          label,
          style: AppTypography.bodySmall(color: Colors.white54),
        ),
      ],
    );
  }
}

class _MetaDot extends StatelessWidget {
  const _MetaDot();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Text(
        '\u00B7',
        style: AppTypography.bodySmall(color: Colors.white24),
      ),
    );
  }
}
