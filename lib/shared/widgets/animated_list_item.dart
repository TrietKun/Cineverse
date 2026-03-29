import 'package:flutter/material.dart';

// ---------------------------------------------------------------------------
// FadeSlideAnimation
// ---------------------------------------------------------------------------

/// Wraps any child with a configurable fade + slide-up entrance animation.
///
/// The animation plays once when the widget is first inserted into the tree.
/// Use [delay] to stagger multiple items and [offset] to control how far
/// the child slides from its initial position.
class FadeSlideAnimation extends StatefulWidget {
  const FadeSlideAnimation({
    super.key,
    required this.child,
    this.delay = Duration.zero,
    this.duration = const Duration(milliseconds: 400),
    this.offset = 30.0,
    this.curve = Curves.easeOutCubic,
    this.slideDirection = AxisDirection.up,
  });

  final Widget child;
  final Duration delay;
  final Duration duration;
  final double offset;
  final Curve curve;
  final AxisDirection slideDirection;

  @override
  State<FadeSlideAnimation> createState() => _FadeSlideAnimationState();
}

class _FadeSlideAnimationState extends State<FadeSlideAnimation>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fadeAnimation;
  late final Animation<Offset> _slideAnimation;
  bool _hasStarted = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    );

    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: widget.curve,
    );

    final Offset begin;
    switch (widget.slideDirection) {
      case AxisDirection.up:
        begin = Offset(0, widget.offset);
      case AxisDirection.down:
        begin = Offset(0, -widget.offset);
      case AxisDirection.left:
        begin = Offset(widget.offset, 0);
      case AxisDirection.right:
        begin = Offset(-widget.offset, 0);
    }

    _slideAnimation = Tween<Offset>(
      begin: begin,
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: widget.curve,
    ));

    _startAfterDelay();
  }

  Future<void> _startAfterDelay() async {
    if (widget.delay > Duration.zero) {
      await Future.delayed(widget.delay);
    }
    if (mounted && !_hasStarted) {
      _hasStarted = true;
      _controller.forward();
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
      builder: (context, child) {
        return Opacity(
          opacity: _fadeAnimation.value,
          child: Transform.translate(
            offset: _slideAnimation.value,
            child: child,
          ),
        );
      },
      child: widget.child,
    );
  }
}

// ---------------------------------------------------------------------------
// StaggeredAnimationBuilder
// ---------------------------------------------------------------------------

/// Provides a staggered animation for list items based on their [index].
///
/// Each item fades in and slides up with a delay proportional to its index.
/// Use [baseDelay] to control the interval between consecutive items.
class StaggeredAnimationBuilder extends StatefulWidget {
  const StaggeredAnimationBuilder({
    super.key,
    required this.index,
    required this.child,
    this.baseDelay = const Duration(milliseconds: 80),
    this.duration = const Duration(milliseconds: 400),
    this.offset = 30.0,
    this.curve = Curves.easeOutCubic,
    this.slideDirection = AxisDirection.up,
    this.maxDelay = const Duration(milliseconds: 600),
  });

  final int index;
  final Widget child;
  final Duration baseDelay;
  final Duration duration;
  final double offset;
  final Curve curve;
  final AxisDirection slideDirection;

  /// Cap on the maximum stagger delay so that items far down the list
  /// don't wait too long.
  final Duration maxDelay;

  @override
  State<StaggeredAnimationBuilder> createState() =>
      _StaggeredAnimationBuilderState();
}

class _StaggeredAnimationBuilderState extends State<StaggeredAnimationBuilder> {
  @override
  Widget build(BuildContext context) {
    final rawDelay = widget.baseDelay * widget.index;
    final clampedDelay = rawDelay > widget.maxDelay ? widget.maxDelay : rawDelay;

    return FadeSlideAnimation(
      delay: clampedDelay,
      duration: widget.duration,
      offset: widget.offset,
      curve: widget.curve,
      slideDirection: widget.slideDirection,
      child: widget.child,
    );
  }
}

// ---------------------------------------------------------------------------
// PulseAnimation
// ---------------------------------------------------------------------------

/// A subtle, looping scale-pulse animation for attention-grabbing elements.
///
/// The widget gently pulses between [minScale] and [maxScale] with the given
/// [duration] for one full cycle.
class PulseAnimation extends StatefulWidget {
  const PulseAnimation({
    super.key,
    required this.child,
    this.duration = const Duration(milliseconds: 1800),
    this.minScale = 0.97,
    this.maxScale = 1.03,
    this.curve = Curves.easeInOut,
  });

  final Widget child;
  final Duration duration;
  final double minScale;
  final double maxScale;
  final Curve curve;

  @override
  State<PulseAnimation> createState() => _PulseAnimationState();
}

class _PulseAnimationState extends State<PulseAnimation>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    );

    _scaleAnimation = Tween<double>(
      begin: widget.minScale,
      end: widget.maxScale,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: widget.curve,
    ));

    _controller.repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scaleAnimation,
      child: widget.child,
    );
  }
}

// ---------------------------------------------------------------------------
// ScaleOnTap
// ---------------------------------------------------------------------------

/// Wraps a child with a smooth spring-based scale-down on press.
class ScaleOnTap extends StatefulWidget {
  const ScaleOnTap({
    super.key,
    required this.child,
    required this.onTap,
    this.scaleDown = 0.95,
  });

  final Widget child;
  final VoidCallback onTap;
  final double scaleDown;

  @override
  State<ScaleOnTap> createState() => _ScaleOnTapState();
}

class _ScaleOnTapState extends State<ScaleOnTap>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 150),
      reverseDuration: const Duration(milliseconds: 200),
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: widget.scaleDown).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeOutCubic,
        reverseCurve: Curves.elasticOut,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      onTapDown: (_) => _controller.forward(),
      onTapUp: (_) => _controller.reverse(),
      onTapCancel: () => _controller.reverse(),
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: widget.child,
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// AnimatedCountUp
// ---------------------------------------------------------------------------

/// Animates a number counting up from 0 to [end].
class AnimatedCountUp extends StatefulWidget {
  const AnimatedCountUp({
    super.key,
    required this.end,
    required this.style,
    this.duration = const Duration(milliseconds: 1200),
    this.delay = Duration.zero,
    this.curve = Curves.easeOutCubic,
  });

  final int end;
  final TextStyle style;
  final Duration duration;
  final Duration delay;
  final Curve curve;

  @override
  State<AnimatedCountUp> createState() => _AnimatedCountUpState();
}

class _AnimatedCountUpState extends State<AnimatedCountUp>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    );
    _animation = Tween<double>(begin: 0, end: widget.end.toDouble()).animate(
      CurvedAnimation(parent: _controller, curve: widget.curve),
    );
    _startAfterDelay();
  }

  Future<void> _startAfterDelay() async {
    if (widget.delay > Duration.zero) {
      await Future.delayed(widget.delay);
    }
    if (mounted) _controller.forward();
  }

  @override
  void didUpdateWidget(AnimatedCountUp oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.end != widget.end) {
      _animation = Tween<double>(
        begin: 0,
        end: widget.end.toDouble(),
      ).animate(
        CurvedAnimation(parent: _controller, curve: widget.curve),
      );
      _controller.forward(from: 0);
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
      animation: _animation,
      builder: (context, child) {
        return Text(
          _animation.value.round().toString(),
          style: widget.style,
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
// ShimmerGlow
// ---------------------------------------------------------------------------

/// A subtle shimmer glow overlay that plays once when the widget mounts.
class ShimmerGlow extends StatefulWidget {
  const ShimmerGlow({
    super.key,
    required this.child,
    this.duration = const Duration(milliseconds: 1200),
    this.delay = Duration.zero,
  });

  final Widget child;
  final Duration duration;
  final Duration delay;

  @override
  State<ShimmerGlow> createState() => _ShimmerGlowState();
}

class _ShimmerGlowState extends State<ShimmerGlow>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    );
    _startAfterDelay();
  }

  Future<void> _startAfterDelay() async {
    if (widget.delay > Duration.zero) {
      await Future.delayed(widget.delay);
    }
    if (mounted) _controller.forward();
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
      builder: (context, child) {
        return Stack(
          children: [
            child!,
            if (_controller.isAnimating)
              Positioned.fill(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: ShaderMask(
                    shaderCallback: (bounds) {
                      return LinearGradient(
                        begin: Alignment(-1.0 + 3.0 * _controller.value, 0),
                        end: Alignment(-0.5 + 3.0 * _controller.value, 0),
                        colors: [
                          Colors.transparent,
                          Colors.white.withValues(alpha: 0.15),
                          Colors.transparent,
                        ],
                      ).createShader(bounds);
                    },
                    blendMode: BlendMode.srcATop,
                    child: Container(
                      color: Colors.white.withValues(alpha: 0.05),
                    ),
                  ),
                ),
              ),
          ],
        );
      },
      child: widget.child,
    );
  }
}

// ---------------------------------------------------------------------------
// LetterByLetterAnimation
// ---------------------------------------------------------------------------

/// Animates text appearing letter by letter.
class LetterByLetterAnimation extends StatefulWidget {
  const LetterByLetterAnimation({
    super.key,
    required this.text,
    required this.style,
    this.letterDuration = const Duration(milliseconds: 80),
    this.delay = Duration.zero,
  });

  final String text;
  final TextStyle style;
  final Duration letterDuration;
  final Duration delay;

  @override
  State<LetterByLetterAnimation> createState() =>
      _LetterByLetterAnimationState();
}

class _LetterByLetterAnimationState extends State<LetterByLetterAnimation>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<int> _charCount;

  @override
  void initState() {
    super.initState();
    final totalDuration = widget.letterDuration * widget.text.length;
    _controller = AnimationController(
      vsync: this,
      duration: totalDuration,
    );
    _charCount = IntTween(begin: 0, end: widget.text.length).animate(
      CurvedAnimation(parent: _controller, curve: Curves.linear),
    );
    _startAfterDelay();
  }

  Future<void> _startAfterDelay() async {
    if (widget.delay > Duration.zero) {
      await Future.delayed(widget.delay);
    }
    if (mounted) _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _charCount,
      builder: (context, child) {
        final visibleText = widget.text.substring(0, _charCount.value);
        return Text(
          visibleText,
          style: widget.style,
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
// AnimatedGradientContainer
// ---------------------------------------------------------------------------

/// A container whose gradient colors shift over time.
class AnimatedGradientContainer extends StatefulWidget {
  const AnimatedGradientContainer({
    super.key,
    required this.child,
    this.colors,
    this.duration = const Duration(seconds: 3),
  });

  final Widget child;
  final List<List<Color>>? colors;
  final Duration duration;

  @override
  State<AnimatedGradientContainer> createState() =>
      _AnimatedGradientContainerState();
}

class _AnimatedGradientContainerState extends State<AnimatedGradientContainer>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    )..repeat(reverse: true);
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
      builder: (context, child) {
        final defaultColors = [
          [
            const Color(0xFFE50914).withValues(alpha: 0.3),
            const Color(0xFF0A0A0F),
          ],
          [
            const Color(0xFFE50914).withValues(alpha: 0.15),
            const Color(0xFF141420),
          ],
        ];

        final colorSets = widget.colors ?? defaultColors;
        final from = colorSets[0];
        final to = colorSets[1];

        return Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color.lerp(from[0], to[0], _controller.value)!,
                Color.lerp(from[1], to[1], _controller.value)!,
              ],
            ),
          ),
          child: child,
        );
      },
      child: widget.child,
    );
  }
}
