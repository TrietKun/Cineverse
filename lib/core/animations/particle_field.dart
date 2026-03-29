import 'dart:math';

import 'package:flutter/material.dart';

/// A starfield particle system that renders softly drifting, twinkling dots.
///
/// Place behind content to create a cinematic ambient background effect.
/// The widget sizes itself to its parent.
class ParticleField extends StatefulWidget {
  const ParticleField({
    super.key,
    this.particleCount = 40,
    this.color = Colors.white,
  });

  /// Number of particles to render.
  final int particleCount;

  /// Base color of the particles.
  final Color color;

  @override
  State<ParticleField> createState() => _ParticleFieldState();
}

class _ParticleFieldState extends State<ParticleField>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final List<_Particle> _particles;
  final Random _rng = Random();

  @override
  void initState() {
    super.initState();
    _particles = List.generate(
      widget.particleCount,
      (_) => _Particle.random(_rng),
    );
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 60),
    )
      ..addListener(_tick)
      ..repeat();
  }

  void _tick() {
    for (final p in _particles) {
      // Drift upward.
      p.y -= p.speed * 0.0003;
      if (p.y < -0.05) {
        p.y = 1.05;
        p.x = _rng.nextDouble();
      }
      // Twinkle: oscillate opacity.
      p.opacityPhase += p.twinkleSpeed * 0.02;
      p.currentOpacity =
          p.baseOpacity + sin(p.opacityPhase) * p.baseOpacity * 0.5;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        return CustomPaint(
          painter: _ParticlePainter(
            particles: _particles,
            color: widget.color,
          ),
          size: Size.infinite,
        );
      },
    );
  }
}

class _Particle {
  double x;
  double y;
  double size;
  double baseOpacity;
  double currentOpacity;
  double speed;
  double twinkleSpeed;
  double opacityPhase;

  _Particle({
    required this.x,
    required this.y,
    required this.size,
    required this.baseOpacity,
    required this.speed,
    required this.twinkleSpeed,
    required this.opacityPhase,
  }) : currentOpacity = baseOpacity;

  factory _Particle.random(Random rng) {
    return _Particle(
      x: rng.nextDouble(),
      y: rng.nextDouble(),
      size: 0.5 + rng.nextDouble() * 2.0,
      baseOpacity: 0.1 + rng.nextDouble() * 0.5,
      speed: 0.2 + rng.nextDouble() * 0.8,
      twinkleSpeed: 0.5 + rng.nextDouble() * 1.5,
      opacityPhase: rng.nextDouble() * pi * 2,
    );
  }
}

class _ParticlePainter extends CustomPainter {
  _ParticlePainter({
    required this.particles,
    required this.color,
  });

  final List<_Particle> particles;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    for (final p in particles) {
      paint.color = color.withValues(
        alpha: p.currentOpacity.clamp(0.0, 1.0),
      );
      canvas.drawCircle(
        Offset(p.x * size.width, p.y * size.height),
        p.size,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _ParticlePainter oldDelegate) => true;
}
