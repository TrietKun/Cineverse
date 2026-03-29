import 'dart:async';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:sensors_plus/sensors_plus.dart';

/// Wraps [child] with a subtle 3D tilt effect driven by the device gyroscope.
///
/// On simulators and desktop where gyroscope data is unavailable, the widget
/// falls back to pointer-position-based tilt.
class TiltCard extends StatefulWidget {
  const TiltCard({
    super.key,
    required this.child,
    this.maxTilt = 6.0,
    this.glareEnabled = true,
  });

  /// The widget to apply the tilt transform to.
  final Widget child;

  /// Maximum tilt angle in degrees on each axis.
  final double maxTilt;

  /// Whether to show the subtle glare/shine overlay.
  final bool glareEnabled;

  @override
  State<TiltCard> createState() => _TiltCardState();
}

class _TiltCardState extends State<TiltCard> {
  double _tiltX = 0.0;
  double _tiltY = 0.0;
  double _targetX = 0.0;
  double _targetY = 0.0;
  bool _usePointerFallback = true;

  StreamSubscription<GyroscopeEvent>? _gyroSub;

  @override
  void initState() {
    super.initState();
    _initGyroscope();
  }

  void _initGyroscope() {
    try {
      _gyroSub = gyroscopeEventStream(
        samplingPeriod: const Duration(milliseconds: 32),
      ).listen(
        (event) {
          if (_usePointerFallback) {
            setState(() => _usePointerFallback = false);
          }
          _targetX = (event.y * 4.0).clamp(-widget.maxTilt, widget.maxTilt);
          _targetY = (-event.x * 4.0).clamp(-widget.maxTilt, widget.maxTilt);
          _lerp();
        },
        onError: (_) {
          // Gyroscope not available -- keep pointer fallback.
        },
      );
    } catch (_) {
      // sensors_plus may throw on unsupported platforms.
    }
  }

  void _lerp() {
    setState(() {
      _tiltX += (_targetX - _tiltX) * 0.15;
      _tiltY += (_targetY - _tiltY) * 0.15;
    });
  }

  void _onPointerMove(PointerEvent event, BoxConstraints constraints) {
    if (!_usePointerFallback) return;
    final dx = (event.localPosition.dx / constraints.maxWidth - 0.5) * 2;
    final dy = (event.localPosition.dy / constraints.maxHeight - 0.5) * 2;
    _targetX = (dx * widget.maxTilt).clamp(-widget.maxTilt, widget.maxTilt);
    _targetY = (dy * widget.maxTilt).clamp(-widget.maxTilt, widget.maxTilt);
    _lerp();
  }

  void _onPointerExit(PointerExitEvent _) {
    if (!_usePointerFallback) return;
    _targetX = 0;
    _targetY = 0;
    _lerp();
  }

  @override
  void dispose() {
    _gyroSub?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final radX = _tiltY * (3.14159 / 180);
    final radY = _tiltX * (3.14159 / 180);

    // Glare: map tilt to alignment for a gradient hotspot.
    final glareOpacity =
        ((_tiltX.abs() + _tiltY.abs()) / (widget.maxTilt * 2))
            .clamp(0.0, 0.15);

    return LayoutBuilder(
      builder: (context, constraints) {
        return MouseRegion(
          onExit: _onPointerExit,
          child: Listener(
            onPointerMove: (e) => _onPointerMove(e, constraints),
            child: Transform(
              alignment: Alignment.center,
              transform: Matrix4.identity()
                ..setEntry(3, 2, 0.001) // perspective
                ..rotateX(radX)
                ..rotateY(radY),
              child: Stack(
                children: [
                  widget.child,
                  if (widget.glareEnabled)
                    Positioned.fill(
                      child: IgnorePointer(
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            gradient: LinearGradient(
                              begin: Alignment(
                                (_tiltX / widget.maxTilt).clamp(-1.0, 1.0),
                                (_tiltY / widget.maxTilt).clamp(-1.0, 1.0),
                              ),
                              end: Alignment(
                                (-_tiltX / widget.maxTilt).clamp(-1.0, 1.0),
                                (-_tiltY / widget.maxTilt).clamp(-1.0, 1.0),
                              ),
                              colors: [
                                Colors.white.withValues(alpha: glareOpacity),
                                Colors.transparent,
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
