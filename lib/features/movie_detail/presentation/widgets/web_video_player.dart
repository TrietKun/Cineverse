import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:webview_flutter_wkwebview/webview_flutter_wkwebview.dart';

import 'package:cineverse/core/l10n/app_localizations.dart';
import 'package:cineverse/core/theme/app_colors.dart';
import 'package:cineverse/core/theme/app_typography.dart';

/// Full-screen WebView video player shared by the trailer and episode players.
///
/// [sources] is an ordered fallback list. A source is considered dead when the
/// main document fails to connect, answers with an HTTP error, or never
/// finishes loading within [_loadTimeout] — in which case the next source is
/// tried automatically. Once every source is exhausted the user gets an
/// actionable error instead of an endless spinner, which is what happens when
/// the upstream streaming CDN is down.
class WebVideoPlayer extends StatefulWidget {
  const WebVideoPlayer({
    super.key,
    required this.title,
    required this.sources,
    required this.autoPlayScript,
  });

  final String title;

  /// Ordered playback URLs, most preferred first. Must not be empty.
  final List<String> sources;

  /// JavaScript injected once a source finishes loading, to start playback.
  final String autoPlayScript;

  @override
  State<WebVideoPlayer> createState() => _WebVideoPlayerState();
}

class _WebVideoPlayerState extends State<WebVideoPlayer> {
  /// A source that has not finished loading by then is treated as dead.
  static const Duration _loadTimeout = Duration(seconds: 20);

  late WebViewController _controller;
  int _sourceIndex = 0;
  int _attemptId = 0;
  bool _isLoading = true;
  bool _failed = false;
  Timer? _timeoutTimer;

  @override
  void initState() {
    super.initState();

    // Allow landscape for video playback.
    SystemChrome.setPreferredOrientations(DeviceOrientation.values);

    _startAttempt();
  }

  @override
  void dispose() {
    _timeoutTimer?.cancel();
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    super.dispose();
  }

  String get _currentSource => widget.sources[_sourceIndex];

  /// Builds a controller whose delegate is bound to [attempt], so callbacks
  /// arriving late from an abandoned source cannot touch the current one.
  WebViewController _createController(int attempt) {
    // Platform-specific: allow autoplay without a user gesture on iOS.
    late final PlatformWebViewControllerCreationParams params;
    if (Platform.isIOS) {
      params = WebKitWebViewControllerCreationParams(
        allowsInlineMediaPlayback: true,
        mediaTypesRequiringUserAction: const <PlaybackMediaTypes>{},
      );
    } else {
      params = const PlatformWebViewControllerCreationParams();
    }

    return WebViewController.fromPlatformCreationParams(params)
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(Colors.black)
      ..enableZoom(false)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageFinished: (_) => _onLoaded(attempt),
          onWebResourceError: (error) {
            // Sub-resource failures (ads, trackers) must not kill playback.
            if (error.isForMainFrame == false) return;
            _onFailure(
              attempt,
              '${error.errorType ?? 'error'} (${error.errorCode}): '
              '${error.description}',
            );
          },
          onHttpError: (error) {
            final failingUrl = error.request?.uri.toString();
            if (failingUrl != null && failingUrl != _currentSource) return;
            _onFailure(
              attempt,
              'HTTP ${error.response?.statusCode}',
            );
          },
        ),
      );
  }

  /// Loads [_sourceIndex] and arms the stall timeout. Callers own any
  /// accompanying state transition.
  void _startAttempt() {
    final attempt = ++_attemptId;
    _controller = _createController(attempt);
    _timeoutTimer?.cancel();
    _timeoutTimer = Timer(
      _loadTimeout,
      () => _onFailure(attempt, 'no response within ${_loadTimeout.inSeconds}s'),
    );
    _controller.loadRequest(Uri.parse(_currentSource));
  }

  void _switchToSource(int index) {
    setState(() {
      _sourceIndex = index;
      _isLoading = true;
      _failed = false;
    });
    _startAttempt();
  }

  void _onLoaded(int attempt) {
    if (!mounted || attempt != _attemptId) return;
    _timeoutTimer?.cancel();
    setState(() => _isLoading = false);
    _controller.runJavaScript(widget.autoPlayScript);
  }

  void _onFailure(int attempt, String reason) {
    if (!mounted || attempt != _attemptId) return;
    _timeoutTimer?.cancel();
    debugPrint(
      'WebVideoPlayer: source $_currentSource failed — $reason '
      '(${_sourceIndex + 1}/${widget.sources.length})',
    );

    final nextIndex = _sourceIndex + 1;
    if (nextIndex < widget.sources.length) {
      _switchToSource(nextIndex);
      return;
    }

    // Invalidate any further callbacks from the exhausted source.
    _attemptId++;
    setState(() {
      _isLoading = false;
      _failed = true;
    });
  }

  Future<void> _openInBrowser() async {
    final uri = Uri.tryParse(widget.sources.first);
    if (uri == null) return;

    final messenger = ScaffoldMessenger.of(context);
    final l10n = AppLocalizations.of(context);
    try {
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
      if (!launched) {
        messenger.showSnackBar(
          SnackBar(content: Text(l10n.cannotOpenBrowser)),
        );
      }
    } on PlatformException catch (error) {
      debugPrint('WebVideoPlayer._openInBrowser($uri) failed: $error');
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.cannotOpenBrowser)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: AppColors.darkVoid,
        foregroundColor: Colors.white,
        elevation: 0,
        title: Text(
          widget.title,
          style: AppTypography.titleSmall(color: Colors.white),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
      body: _failed
          ? _PlaybackError(
              l10n: l10n,
              onRetry: () => _switchToSource(0),
              onOpenInBrowser: _openInBrowser,
            )
          : Stack(
              children: [
                WebViewWidget(
                  key: ValueKey<int>(_attemptId),
                  controller: _controller,
                ),
                if (_isLoading)
                  const Center(
                    child: CircularProgressIndicator(color: AppColors.gold),
                  ),
              ],
            ),
    );
  }
}

/// Shown when every playback source has failed.
class _PlaybackError extends StatelessWidget {
  const _PlaybackError({
    required this.l10n,
    required this.onRetry,
    required this.onOpenInBrowser,
  });

  final AppLocalizations l10n;
  final VoidCallback onRetry;
  final Future<void> Function() onOpenInBrowser;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.videocam_off_rounded,
              color: AppColors.gold,
              size: 56,
            ),
            const SizedBox(height: 20),
            Text(
              l10n.playbackFailed,
              textAlign: TextAlign.center,
              style: AppTypography.titleMedium(color: Colors.white),
            ),
            const SizedBox(height: 10),
            Text(
              l10n.playbackFailedMessage,
              textAlign: TextAlign.center,
              style: AppTypography.bodySmall(color: Colors.white60),
            ),
            const SizedBox(height: 28),
            FilledButton.icon(
              onPressed: onRetry,
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.gold,
                foregroundColor: AppColors.darkVoid,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
              ),
              icon: const Icon(Icons.refresh_rounded, size: 20),
              label: Text(
                l10n.retry,
                style: AppTypography.labelLarge(color: AppColors.darkVoid),
              ),
            ),
            const SizedBox(height: 8),
            TextButton.icon(
              onPressed: onOpenInBrowser,
              icon: const Icon(
                Icons.open_in_new_rounded,
                size: 18,
                color: Colors.white70,
              ),
              label: Text(
                l10n.openInBrowser,
                style: AppTypography.labelMedium(color: Colors.white70),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
