import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:webview_flutter_wkwebview/webview_flutter_wkwebview.dart';

/// In-app YouTube trailer player with autoplay.
///
/// Uses platform-specific WebKit config on iOS to allow media autoplay
/// without user gesture, then loads YouTube mobile and auto-clicks play.
class TrailerPlayer extends StatefulWidget {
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

  @override
  State<TrailerPlayer> createState() => _TrailerPlayerState();
}

class _TrailerPlayerState extends State<TrailerPlayer> {
  late final WebViewController _controller;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();

    SystemChrome.setPreferredOrientations(DeviceOrientation.values);

    // Platform-specific: allow autoplay without user gesture on iOS
    late final PlatformWebViewControllerCreationParams params;
    if (Platform.isIOS) {
      params = WebKitWebViewControllerCreationParams(
        allowsInlineMediaPlayback: true,
        mediaTypesRequiringUserAction: const <PlaybackMediaTypes>{},
      );
    } else {
      params = const PlatformWebViewControllerCreationParams();
    }

    final controller = WebViewController.fromPlatformCreationParams(params)
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(Colors.black)
      ..enableZoom(false)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageFinished: (_) {
            if (mounted) setState(() => _isLoading = false);
            // Auto-click play after page loads
            _autoPlay();
          },
        ),
      )
      ..loadRequest(
        Uri.parse(
          'https://inv.nadeko.net/embed/${widget.videoKey}?autoplay=1&quality=720',
        ),
      );

    _controller = controller;
  }

  void _autoPlay() {
    _controller.runJavaScript('''
      function tryPlay() {
        var videos = document.querySelectorAll('video');
        videos.forEach(function(v) {
          v.muted = false;
          v.play().catch(function(){});
        });
        // Also click any play buttons
        document.querySelectorAll(
          'button[aria-label="Play"], .ytp-large-play-button, .ytp-play-button, [class*="play"]'
        ).forEach(function(b) { b.click(); });
      }
      tryPlay();
      setTimeout(tryPlay, 800);
      setTimeout(tryPlay, 1500);
      setTimeout(tryPlay, 2500);
      setTimeout(tryPlay, 4000);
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
