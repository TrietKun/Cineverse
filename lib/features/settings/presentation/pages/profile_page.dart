import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'package:cineverse/features/auth/presentation/providers/auth_provider.dart';
import 'package:cineverse/features/watchlist/presentation/providers/watchlist_provider.dart';
import 'package:cineverse/shared/widgets/animated_list_item.dart';

/// Cinematic profile page with gradient header and gold accents.
class ProfilePage extends ConsumerWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLoggedIn = ref.watch(isLoggedInProvider);

    return Scaffold(
      backgroundColor: const Color(0xFF0F0F1E),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F0F1E),
        surfaceTintColor: Colors.transparent,
        title: Text(
          'PROFILE',
          style: GoogleFonts.playfairDisplay(
            fontWeight: FontWeight.bold,
            color: Colors.white,
            fontSize: 20,
            letterSpacing: 2,
          ),
        ),
        centerTitle: false,
        actions: [
          IconButton(
            onPressed: () => _navigateToSettings(context),
            icon: const Icon(Icons.settings_rounded, color: Colors.white54),
            tooltip: 'Settings',
          ),
        ],
      ),
      body: isLoggedIn
          ? const _AuthenticatedProfile()
          : const _UnauthenticatedProfile(),
    );
  }

  void _navigateToSettings(BuildContext context) {
    context.push('/settings');
  }
}

// ---------------------------------------------------------------------------
// Authenticated Profile
// ---------------------------------------------------------------------------

class _AuthenticatedProfile extends ConsumerWidget {
  const _AuthenticatedProfile();

  static const _gold = Color(0xFFC8A96E);
  static const _darkVoid = Color(0xFF070710);
  static const _darkAbyss = Color(0xFF0F0F1E);
  static const _darkInk = Color(0xFF1C1C2E);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);
    final watchlistState = ref.watch(watchlistProvider);
    final watchlistCount = watchlistState.maybeWhen(
      data: (items) => items.length,
      orElse: () => 0,
    );

    final avatarUrl = user?.avatarUrl;
    final username = user?.username ?? '';
    final name = user?.name ?? '';

    return SingleChildScrollView(
      child: Column(
        children: [
          // Gradient header
          Container(
            width: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [_darkVoid, _darkAbyss],
              ),
            ),
            child: Column(
              children: [
                const SizedBox(height: 32),

                // Avatar with gold border
                FadeSlideAnimation(
                  delay: const Duration(milliseconds: 100),
                  duration: const Duration(milliseconds: 400),
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: _gold, width: 2),
                      boxShadow: [
                        BoxShadow(
                          color: _gold.withValues(alpha: 0.2),
                          blurRadius: 20,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                    child: CircleAvatar(
                      radius: 60,
                      backgroundColor: _darkInk,
                      backgroundImage:
                          avatarUrl != null ? NetworkImage(avatarUrl) : null,
                      child: avatarUrl == null
                          ? Text(
                              username.isNotEmpty
                                  ? username[0].toUpperCase()
                                  : '?',
                              style: GoogleFonts.playfairDisplay(
                                fontSize: 42,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                              ),
                            )
                          : null,
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Name
                if (name.isNotEmpty)
                  FadeSlideAnimation(
                    delay: const Duration(milliseconds: 200),
                    duration: const Duration(milliseconds: 350),
                    child: Text(
                      name,
                      style: GoogleFonts.playfairDisplay(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),

                // Username
                FadeSlideAnimation(
                  delay: const Duration(milliseconds: 300),
                  duration: const Duration(milliseconds: 350),
                  child: Text(
                    '@$username',
                    style: GoogleFonts.dmSans(
                      fontSize: 14,
                      color: Colors.white38,
                    ),
                  ),
                ),

                const SizedBox(height: 28),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                // Stats row with glass cards
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                      child: FadeSlideAnimation(
                        delay: const Duration(milliseconds: 400),
                        duration: const Duration(milliseconds: 350),
                        child: _StatCard(
                          label: 'Watchlist',
                          value: watchlistCount,
                          icon: Icons.bookmark_rounded,
                          delay: const Duration(milliseconds: 600),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: FadeSlideAnimation(
                        delay: const Duration(milliseconds: 500),
                        duration: const Duration(milliseconds: 350),
                        child: _StatCard(
                          label: 'Ratings',
                          value: 0,
                          icon: Icons.star_rounded,
                          delay: const Duration(milliseconds: 700),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: FadeSlideAnimation(
                        delay: const Duration(milliseconds: 600),
                        duration: const Duration(milliseconds: 350),
                        child: _StatCard(
                          label: 'Reviews',
                          value: 0,
                          icon: Icons.rate_review_rounded,
                          delay: const Duration(milliseconds: 800),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 40),

                // Logout button
                FadeSlideAnimation(
                  delay: const Duration(milliseconds: 700),
                  duration: const Duration(milliseconds: 350),
                  child: SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: () => _confirmLogout(context, ref),
                      icon: const Icon(Icons.logout_rounded, size: 18),
                      label: Text(
                        'Logout',
                        style: GoogleFonts.dmSans(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: const Color(0xFFE50914),
                        side: const BorderSide(color: Color(0xFFE50914)),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _confirmLogout(BuildContext context, WidgetRef ref) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: _darkInk,
        title: Text(
          'Logout',
          style: GoogleFonts.playfairDisplay(color: Colors.white),
        ),
        content: Text(
          'Are you sure you want to logout? Your local watchlist '
          'data will be preserved.',
          style: GoogleFonts.dmSans(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(
              'Cancel',
              style: GoogleFonts.dmSans(color: Colors.white54),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: TextButton.styleFrom(
              foregroundColor: const Color(0xFFE50914),
            ),
            child: Text(
              'Logout',
              style: GoogleFonts.dmSans(color: const Color(0xFFE50914)),
            ),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      ref.read(authProvider.notifier).logout();
    }
  }
}

// ---------------------------------------------------------------------------
// Unauthenticated Profile
// ---------------------------------------------------------------------------

class _UnauthenticatedProfile extends StatelessWidget {
  const _UnauthenticatedProfile();

  static const _gold = Color(0xFFC8A96E);
  static const _darkVoid = Color(0xFF070710);
  static const _darkAbyss = Color(0xFF0F0F1E);
  static const _darkInk = Color(0xFF1C1C2E);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          // Gradient header area
          Container(
            width: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [_darkVoid, _darkAbyss],
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 48),
              child: Column(
                children: [
                  // Avatar placeholder with pulse
                  PulseAnimation(
                    duration: const Duration(milliseconds: 2000),
                    minScale: 0.97,
                    maxScale: 1.03,
                    child: Container(
                      width: 110,
                      height: 110,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: _darkInk,
                        border: Border.all(
                          color: _gold.withValues(alpha: 0.3),
                          width: 2,
                        ),
                      ),
                      child: Icon(
                        Icons.person_outline_rounded,
                        size: 52,
                        color: _gold.withValues(alpha: 0.4),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  FadeSlideAnimation(
                    delay: const Duration(milliseconds: 200),
                    duration: const Duration(milliseconds: 400),
                    child: Text(
                      'Login to sync your watchlist',
                      style: GoogleFonts.playfairDisplay(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: 8),

                  FadeSlideAnimation(
                    delay: const Duration(milliseconds: 350),
                    duration: const Duration(milliseconds: 400),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 40),
                      child: Text(
                        'Sign in with your TMDb account to sync your watchlist '
                        'and rate movies across devices.',
                        style: GoogleFonts.dmSans(
                          fontSize: 14,
                          color: Colors.white38,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          FadeSlideAnimation(
            delay: const Duration(milliseconds: 500),
            duration: const Duration(milliseconds: 400),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: () => _navigateToLogin(context),
                  icon: const Icon(Icons.login_rounded, size: 18),
                  label: Text(
                    'Sign In',
                    style: GoogleFonts.dmSans(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  style: FilledButton.styleFrom(
                    backgroundColor: _gold,
                    foregroundColor: _darkVoid,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _navigateToLogin(BuildContext context) {
    // Projects using go_router: context.push('/login');
  }
}

// ---------------------------------------------------------------------------
// Stat Card with gold accent and count-up
// ---------------------------------------------------------------------------

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.label,
    required this.value,
    required this.icon,
    this.delay = Duration.zero,
  });

  static const _gold = Color(0xFFC8A96E);
  static const _darkInk = Color(0xFF1C1C2E);

  final String label;
  final int value;
  final IconData icon;
  final Duration delay;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: BoxDecoration(
        color: _darkInk.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: _gold.withValues(alpha: 0.1),
          width: 1,
        ),
      ),
      child: Column(
        children: [
          Icon(
            icon,
            size: 28,
            color: _gold,
          ),
          const SizedBox(height: 8),
          AnimatedCountUp(
            end: value,
            delay: delay,
            duration: const Duration(milliseconds: 1000),
            style: GoogleFonts.playfairDisplay(
              fontSize: 24,
              fontWeight: FontWeight.w800,
              color: _gold,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: GoogleFonts.dmSans(
              fontSize: 12,
              color: Colors.white38,
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Settings Page Router (used for push navigation from profile)
// ---------------------------------------------------------------------------

class _SettingsPageRouter extends StatelessWidget {
  const _SettingsPageRouter();

  @override
  Widget build(BuildContext context) {
    return const _SettingsPageProxy();
  }
}

class _SettingsPageProxy extends ConsumerWidget {
  const _SettingsPageProxy();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return const _InlineSettingsPage();
  }
}

class _InlineSettingsPage extends StatelessWidget {
  const _InlineSettingsPage();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0F1E),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F0F1E),
        surfaceTintColor: Colors.transparent,
        iconTheme: const IconThemeData(color: Colors.white70),
        title: Text(
          'SETTINGS',
          style: GoogleFonts.playfairDisplay(
            fontWeight: FontWeight.bold,
            color: Colors.white,
            fontSize: 20,
            letterSpacing: 2,
          ),
        ),
      ),
      body: Center(
        child: Text(
          'Navigate to /settings via go_router',
          style: GoogleFonts.dmSans(color: Colors.white38),
        ),
      ),
    );
  }
}
