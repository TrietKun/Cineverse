import 'package:flutter/material.dart';

import 'package:cineverse/features/movie_detail/presentation/widgets/web_video_player.dart';

/// In-app YouTube trailer player with autoplay.
///
/// Loads the YouTube embed page directly. The privacy-enhanced host is tried
/// first and plain `youtube.com` is the fallback; third-party Invidious
/// mirrors are deliberately not used — they answer WebView traffic with
/// anti-bot challenges instead of the video.
class TrailerPlayer extends StatelessWidget {
  const TrailerPlayer({
    super.key,
    required this.videoKey,
    required this.title,
  });

  final String videoKey;
  final String title;

  static void show(
    BuildContext context, {
    required String videoKey,
    required String title,
  }) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => TrailerPlayer(videoKey: videoKey, title: title),
      ),
    );
  }

  static const String _embedParams =
      'autoplay=1&playsinline=1&rel=0&modestbranding=1';

  /// Clicks through YouTube's own play button when autoplay is refused.
  static const String _autoPlayScript = '''
    function tryPlay() {
      document.querySelectorAll('video').forEach(function(v) {
        v.muted = false;
        v.play().catch(function(){});
      });
      document.querySelectorAll(
        'button[aria-label="Play"], .ytp-large-play-button, .ytp-play-button'
      ).forEach(function(b) { b.click(); });
    }
    tryPlay();
    [800, 1500, 2500, 4000].forEach(function(d) { setTimeout(tryPlay, d); });
  ''';

  @override
  Widget build(BuildContext context) {
    return WebVideoPlayer(
      title: title,
      sources: [
        'https://www.youtube-nocookie.com/embed/$videoKey?$_embedParams',
        'https://www.youtube.com/embed/$videoKey?$_embedParams',
      ],
      autoPlayScript: _autoPlayScript,
    );
  }
}
