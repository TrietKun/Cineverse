import 'dart:io';

import 'package:flutter/material.dart';

import 'package:cineverse/features/movie_detail/domain/entities/movie_detail_entity.dart';
import 'package:cineverse/features/movie_detail/presentation/widgets/web_video_player.dart';

/// Builds the ordered playback URLs for [episode] of [movie].
///
/// The tapped server comes first, then the same episode on every other server,
/// then the direct HLS stream — which only iOS can play as a top-level
/// document, since Android's WebView has no native HLS support. OPhim hands
/// out links to streaming hosts that regularly go dark, so a single URL is not
/// enough to reliably start playback.
List<String> episodePlaybackSources({
  required MovieDetail movie,
  required EpisodeData episode,
}) {
  final sources = <String>[];

  void add(String? url) {
    if (url != null && url.isNotEmpty && !sources.contains(url)) {
      sources.add(url);
    }
  }

  add(episode.linkEmbed);

  // Same episode on the remaining servers. Slugs are the stable identifier,
  // but single-part movies can ship an empty one — fall back to the name.
  bool isSameEpisode(EpisodeData other) => episode.slug.isNotEmpty
      ? other.slug == episode.slug
      : other.name == episode.name;

  for (final server in movie.episodes) {
    for (final other in server.serverData) {
      if (isSameEpisode(other)) add(other.linkEmbed);
    }
  }

  if (Platform.isIOS) {
    add(episode.linkM3u8);
    for (final server in movie.episodes) {
      for (final other in server.serverData) {
        if (isSameEpisode(other)) add(other.linkM3u8);
      }
    }
  }

  return sources;
}

/// Full-screen episode player.
///
/// [sources] holds the same episode across every available OPhim server
/// (plus a direct HLS stream where the platform can play one), so a single
/// dead streaming host no longer blocks playback.
class EpisodePlayer extends StatelessWidget {
  const EpisodePlayer({
    super.key,
    required this.sources,
    required this.title,
  });

  final List<String> sources;
  final String title;

  /// Convenience method to navigate to the player.
  static void show(
    BuildContext context, {
    required List<String> sources,
    required String title,
  }) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => EpisodePlayer(sources: sources, title: title),
      ),
    );
  }

  static const String _autoPlayScript = '''
    function tryPlay() {
      document.querySelectorAll('video').forEach(function(v) {
        v.muted = false;
        v.play().catch(function(){});
      });
      document.querySelectorAll(
        'button[aria-label="Play"], .jw-icon-display, .vjs-big-play-button'
      ).forEach(function(b) { b.click(); });
    }
    tryPlay();
    [1000, 2500, 5000].forEach(function(d) { setTimeout(tryPlay, d); });
  ''';

  @override
  Widget build(BuildContext context) {
    return WebVideoPlayer(
      title: title,
      sources: sources,
      autoPlayScript: _autoPlayScript,
    );
  }
}
