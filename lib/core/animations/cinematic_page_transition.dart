import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Cinematic page transition: incoming page fades in + scales up,
/// outgoing page scales up slightly and fades out.
///
/// Use with GoRouter:
/// ```dart
/// GoRoute(
///   pageBuilder: (context, state) => cinematicTransitionPage(
///     key: state.pageKey,
///     child: const MyScreen(),
///   ),
/// )
/// ```
CustomTransitionPage<void> cinematicTransitionPage({
  required Widget child,
  LocalKey? key,
  Duration duration = const Duration(milliseconds: 400),
}) {
  return CustomTransitionPage<void>(
    key: key,
    child: child,
    transitionDuration: duration,
    reverseTransitionDuration: duration,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final curve = CurvedAnimation(
        parent: animation,
        curve: Curves.easeInOutCubic,
      );

      final secondaryCurve = CurvedAnimation(
        parent: secondaryAnimation,
        curve: Curves.easeInOutCubic,
      );

      // Incoming: fade + scale 0.95 -> 1.0
      final fadeIn = Tween<double>(begin: 0.0, end: 1.0).animate(curve);
      final scaleIn = Tween<double>(begin: 0.95, end: 1.0).animate(curve);

      // Outgoing (when this page is being replaced): scale 1.0 -> 1.05 + slight fade
      final scaleOut =
          Tween<double>(begin: 1.0, end: 1.05).animate(secondaryCurve);
      final fadeOut =
          Tween<double>(begin: 1.0, end: 0.85).animate(secondaryCurve);

      return FadeTransition(
        opacity: fadeOut,
        child: ScaleTransition(
          scale: scaleOut,
          child: FadeTransition(
            opacity: fadeIn,
            child: ScaleTransition(
              scale: scaleIn,
              child: child,
            ),
          ),
        ),
      );
    },
  );
}
