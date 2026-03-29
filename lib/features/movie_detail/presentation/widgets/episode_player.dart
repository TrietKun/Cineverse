import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:webview_flutter_wkwebview/webview_flutter_wkwebview.dart';

/// Full-screen episode player using embed link (WebView).
///
/// Loads the OPhim embed URL and auto-plays the video.
class EpisodePlayer extends StatefulWidget {
  const EpisodePlayer({
    super.key,
    required this.embedUrl,
    required this.title,
  });

  final String embedUrl;
  final String title;

  /// Convenience method to navigate to the player.
  static void show(
    BuildContext context, {
    required String embedUrl,
    required String title,
  }) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => EpisodePlayer(embedUrl: embedUrl, title: title),
      ),
    );
  }

  @override
  State<EpisodePlayer> createState() => _EpisodePlayerState();
}

class _EpisodePlayerState extends State<EpisodePlayer> {
  late final WebViewController _controller;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();

    // Allow landscape for video playback.
    SystemChrome.setPreferredOrientations(DeviceOrientation.values);

    late final PlatformWebViewControllerCreationParams params;
    if (Platform.isIOS) {
      params = WebKitWebViewControllerCreationParams(
        allowsInlineMediaPlayback: true,
        mediaTypesRequiringUserAction: const <PlaybackMediaTypes>{},
      );
    } else {
      params = const PlatformWebViewControllerCreationParams();
    }

    _controller = WebViewController.fromPlatformCreationParams(params)
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(Colors.black)
      ..enableZoom(false)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageFinished: (_) {
            if (mounted) setState(() => _isLoading = false);
            _autoPlay();
          },
        ),
      )
      ..loadRequest(Uri.parse(widget.embedUrl));
  }

  void _autoPlay() {
    _controller.runJavaScript('''
      function tryPlay() {
        var videos = document.querySelectorAll('video');
        videos.forEach(function(v) {
          v.muted = false;
          v.play().catch(function(){});
        });
        document.querySelectorAll(
          'button[aria-label="Play"], .jw-icon-display, [class*="play"], .vjs-big-play-button'
        ).forEach(function(b) { b.click(); });
      }
      tryPlay();
      setTimeout(tryPlay, 1000);
      setTimeout(tryPlay, 2500);
      setTimeout(tryPlay, 5000);
    ''');
  }

  @override
  void dispose() {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const gold = Color(0xFFC8A96E);

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: const Color(0xFF070710),
        foregroundColor: Colors.white,
        elevation: 0,
        title: Text(
          widget.title,
          style: GoogleFonts.dmSans(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
      body: Stack(
        children: [
          WebViewWidget(controller: _controller),
          if (_isLoading)
            const Center(
              child: CircularProgressIndicator(color: gold),
            ),
        ],
      ),
    );
  }
}
