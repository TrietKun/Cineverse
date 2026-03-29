import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:cineverse/features/watchlist/domain/entities/watchlist_entity.dart';
import 'package:cineverse/shared/widgets/cached_image.dart';
import 'package:cineverse/shared/widgets/rating_badge.dart';

/// A card displaying a watchlist movie with poster, title, rating, and year.
class WatchlistItemCard extends StatelessWidget {
  const WatchlistItemCard({
    super.key,
    required this.item,
    required this.onTap,
    required this.onRemove,
    this.isGridMode = false,
  });

  final WatchlistItem item;
  final VoidCallback onTap;
  final VoidCallback onRemove;
  final bool isGridMode;

  @override
  Widget build(BuildContext context) {
    return isGridMode ? _buildGridCard(context) : _buildListCard(context);
  }

  Widget _buildListCard(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF1C1C2E) : Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: isDark
                  ? Colors.black.withValues(alpha: 0.3)
                  : Colors.black.withValues(alpha: 0.08),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
                bottomLeft: Radius.circular(12),
              ),
              child: SizedBox(
                width: 100,
                height: 150,
                child: CachedImage(
                  path: item.thumbUrl ?? item.posterUrl,
                  imageType: ImageType.poster,
                  width: 100,
                  height: 150,
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.libreFranklin(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: isDark ? Colors.white : Colors.black87,
                        height: 1.3,
                      ),
                    ),
                    const SizedBox(height: 6),
                    if (item.year > 0) ...[
                      Text(
                        item.year.toString(),
                        style: GoogleFonts.libreFranklin(
                          fontSize: 13,
                          color: isDark ? Colors.white54 : Colors.black45,
                        ),
                      ),
                      const SizedBox(height: 6),
                    ],
                    if (item.voteAverage > 0)
                      RatingBadge(
                        rating: item.voteAverage,
                        size: RatingBadgeSize.small,
                      ),
                    if (item.lang.isNotEmpty) ...[
                      const SizedBox(height: 6),
                      Text(
                        '${item.quality} - ${item.lang}',
                        style: GoogleFonts.libreFranklin(
                          fontSize: 12,
                          color: isDark ? Colors.white60 : Colors.black54,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            IconButton(
              onPressed: onRemove,
              icon: Icon(
                Icons.bookmark_remove_outlined,
                color: isDark ? Colors.white38 : Colors.black38,
              ),
              tooltip: 'Remove from watchlist',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGridCard(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF1C1C2E) : Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: isDark
                  ? Colors.black.withValues(alpha: 0.3)
                  : Colors.black.withValues(alpha: 0.08),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(12),
                      topRight: Radius.circular(12),
                    ),
                    child: SizedBox(
                      width: double.infinity,
                      child: CachedImage(
                        path: item.thumbUrl ?? item.posterUrl,
                        imageType: ImageType.poster,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  if (item.voteAverage > 0)
                    Positioned(
                      top: 8,
                      left: 8,
                      child: RatingBadge(
                        rating: item.voteAverage,
                        size: RatingBadgeSize.small,
                      ),
                    ),
                  Positioned(
                    top: 4,
                    right: 4,
                    child: IconButton(
                      onPressed: onRemove,
                      icon: const Icon(
                        Icons.bookmark_remove,
                        color: Colors.white,
                        size: 20,
                      ),
                      style: IconButton.styleFrom(
                        backgroundColor: Colors.black45,
                        padding: const EdgeInsets.all(4),
                        minimumSize: const Size(28, 28),
                      ),
                      tooltip: 'Remove from watchlist',
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 8, 8, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.libreFranklin(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: isDark ? Colors.white : Colors.black87,
                      height: 1.3,
                    ),
                  ),
                  if (item.year > 0) ...[
                    const SizedBox(height: 2),
                    Text(
                      item.year.toString(),
                      style: GoogleFonts.libreFranklin(
                        fontSize: 11,
                        color: isDark ? Colors.white38 : Colors.black38,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
