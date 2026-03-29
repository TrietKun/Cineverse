import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';

/// A text widget that periodically triggers a brief RGB-split glitch effect.
///
/// Normally renders the text as-is. Every 8-15 seconds, a 150 ms glitch fires:
/// red channel offset left, cyan channel offset right, with horizontal clip
/// bands for extra grit.
class GlitchText extends StatefulWidget {
  const GlitchText(
    this.text, {
    super.key,
    required this.style,
    this.textAlign,
  });

  /// The text to display.
  final String text;

  /// Base text style (used when not glitching).
  final TextStyle style;

  /// Text alignment.
  final TextAlign? textAlign;

  @override
  State<GlitchText> createState() => _GlitchTextState();
}

class _GlitchTextState extends State<GlitchText>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  Timer? _scheduleTimer;
  final Random _rng = Random();
  bool _glitching = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 150),
    )..addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          setState(() => _glitching = false);
          _controller.reset();
          _scheduleNextGlitch();
        }
      });
    _scheduleNextGlitch();
  }

  void _scheduleNextGlitch() {
    final delay = Duration(seconds: 8 + _rng.nextInt(8)); // 8-15 s
    _scheduleTimer = Timer(delay, () {
      if (!mounted) return;
      setState(() => _glitching = true);
      _controller.forward();
    });
  }

  @override
  void dispose() {
    _scheduleTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_glitching) {
      return Text(
        widget.text,
        style: widget.style,
        textAlign: widget.textAlign,
      );
    }

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final offset = 2.0 * sin(_controller.value * 3.14159 * 2);
        return ClipRect(
          child: Stack(
            children: [
              // Red channel -- offset left.
              Transform.translate(
                offset: Offset(-offset, 0),
                child: Text(
                  widget.text,
                  style: widget.style.copyWith(
                    color: Colors.red.withValues(alpha: 0.7),
                  ),
                  textAlign: widget.textAlign,
                ),
              ),
              // Cyan channel -- offset right.
              Transform.translate(
                offset: Offset(offset, 0),
                child: Text(
                  widget.text,
                  style: widget.style.copyWith(
                    color: Colors.cyan.withValues(alpha: 0.7),
                  ),
                  textAlign: widget.textAlign,
                ),
              ),
              // Main text on top.
              Text(
                widget.text,
                style: widget.style,
                textAlign: widget.textAlign,
              ),
            ],
          ),
        );
      },
    );
  }
}
