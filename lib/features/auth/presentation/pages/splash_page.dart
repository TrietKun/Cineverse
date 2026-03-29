import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:cineverse/core/router/app_router.dart';
import 'package:cineverse/features/auth/presentation/providers/auth_provider.dart';

/// Cinematic splash screen with gold branding.
///
/// Displays an animated "CINEVERSE" title with subtitle and a pulsing
/// 3-dot loading indicator. After 2.5s and an auth check, navigates
/// to the appropriate destination.
class SplashPage extends ConsumerStatefulWidget {
  const SplashPage({super.key});

  @override
  ConsumerState<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends ConsumerState<SplashPage>
    with TickerProviderStateMixin {
  static const _gold = Color(0xFFC8A96E);
  static const _darkVoid = Color(0xFF070710);

  late final AnimationController _fadeScaleController;
  late final Animation<double> _fadeAnimation;
  late final Animation<double> _scaleAnimation;
  late final AnimationController _loadingController;

  @override
  void initState() {
    super.initState();

    _fadeScaleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    _fadeAnimation = CurvedAnimation(
      parent: _fadeScaleController,
      curve: Curves.easeIn,
    );

    _scaleAnimation = Tween<double>(begin: 0.85, end: 1.0).animate(
      CurvedAnimation(
        parent: _fadeScaleController,
        curve: Curves.easeOutBack,
      ),
    );

    _loadingController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat();

    _fadeScaleController.forward();
    _initializeAndNavigate();
  }

  Future<void> _initializeAndNavigate() async {
    await Future.wait([
      Future.delayed(const Duration(milliseconds: 2500)),
      Future(() {
        ref.read(authProvider.notifier).checkAuthStatus();
      }),
    ]);

    if (!mounted) return;

    final authState = ref.read(authProvider);
    if (authState.isAuthenticated) {
      context.go(AppRoutes.home);
    } else {
      context.go(AppRoutes.login);
    }
  }

  @override
  void dispose() {
    _fadeScaleController.dispose();
    _loadingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _darkVoid,
      body: Center(
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: ScaleTransition(
            scale: _scaleAnimation,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // App title
                Text(
                  'CINEVERSE',
                  style: GoogleFonts.playfairDisplay(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                    color: _gold,
                    letterSpacing: 4,
                  ),
                ),
                const SizedBox(height: 12),

                // Subtitle
                Text(
                  'THE CINEMA EXPERIENCE',
                  style: GoogleFonts.dmSans(
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                    color: _gold.withValues(alpha: 0.6),
                    letterSpacing: 3,
                  ),
                ),

                const SizedBox(height: 48),

                // Pulsing loading dots
                _PulsingLoadingDots(
                  controller: _loadingController,
                  color: _gold,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// 3-dot pulsing loading indicator
// ---------------------------------------------------------------------------

class _PulsingLoadingDots extends StatelessWidget {
  const _PulsingLoadingDots({
    required this.controller,
    required this.color,
  });

  final AnimationController controller;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(3, (index) {
            final phase = (controller.value + index * 0.25) % 1.0;
            final scale = 0.5 + 0.5 * _smoothPulse(phase);
            final opacity = 0.4 + 0.6 * _smoothPulse(phase);

            return Transform.scale(
              scale: scale,
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: opacity),
                  shape: BoxShape.circle,
                ),
              ),
            );
          }),
        );
      },
    );
  }

  double _smoothPulse(double t) {
    return (1.0 - (2.0 * t - 1.0).abs()).clamp(0.0, 1.0);
  }
}
