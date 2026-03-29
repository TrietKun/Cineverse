import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../l10n/app_localizations.dart';
import '../../features/auth/presentation/pages/change_password_page.dart';
import '../../features/auth/presentation/pages/forgot_password_page.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/splash_page.dart';
import '../../features/discover/presentation/pages/discover_page.dart';
import '../../features/home/presentation/pages/home_content_page.dart';
import '../../features/home/presentation/pages/see_all_page.dart';
import '../../features/home/presentation/providers/home_provider.dart';
import '../../features/movie_detail/presentation/pages/movie_detail_page.dart';
import '../../features/person_detail/presentation/pages/person_detail_page.dart';
import '../../features/search/presentation/pages/search_page.dart';
import '../../features/settings/presentation/pages/profile_page.dart';
import '../../features/settings/presentation/pages/settings_page.dart';
import '../../features/watchlist/presentation/pages/watchlist_page.dart';

// ---------------------------------------------------------------------------
// Route path constants
// ---------------------------------------------------------------------------

class AppRoutes {
  AppRoutes._();

  static const String splash = '/';
  static const String login = '/login';
  static const String home = '/home';
  static const String discover = '/discover';
  static const String search = '/search';
  static const String watchlist = '/watchlist';
  static const String profile = '/profile';
  static const String settings = '/settings';
  static const String movieDetail = '/movie/:id';
  static const String personDetail = '/person/:id';
  static const String seeAll = '/see-all/:category';
  static const String forgotPassword = '/forgot-password';
  static const String changePassword = '/change-password';
}

// ---------------------------------------------------------------------------
// Navigator keys
// ---------------------------------------------------------------------------

final _rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');
final _shellNavigatorHomeKey =
    GlobalKey<NavigatorState>(debugLabel: 'shellHome');
final _shellNavigatorDiscoverKey =
    GlobalKey<NavigatorState>(debugLabel: 'shellDiscover');
final _shellNavigatorSearchKey =
    GlobalKey<NavigatorState>(debugLabel: 'shellSearch');
final _shellNavigatorWatchlistKey =
    GlobalKey<NavigatorState>(debugLabel: 'shellWatchlist');
final _shellNavigatorProfileKey =
    GlobalKey<NavigatorState>(debugLabel: 'shellProfile');

// ---------------------------------------------------------------------------
// Router provider
// ---------------------------------------------------------------------------

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: AppRoutes.splash,
    debugLogDiagnostics: true,
    routes: [
      // Splash
      GoRoute(
        path: AppRoutes.splash,
        name: 'splash',
        builder: (context, state) => const SplashPage(),
      ),

      // Login
      GoRoute(
        path: AppRoutes.login,
        name: 'login',
        builder: (context, state) => const LoginPage(),
      ),

      // Forgot Password
      GoRoute(
        path: AppRoutes.forgotPassword,
        name: 'forgotPassword',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const ForgotPasswordPage(),
      ),

      // Change Password
      GoRoute(
        path: AppRoutes.changePassword,
        name: 'changePassword',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const ChangePasswordPage(),
      ),

      // Settings (full screen, pushed from profile)
      GoRoute(
        path: AppRoutes.settings,
        name: 'settings',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const SettingsPage(),
      ),

      // Bottom navigation shell
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return ScaffoldWithBottomNav(navigationShell: navigationShell);
        },
        branches: [
          // Home tab
          StatefulShellBranch(
            navigatorKey: _shellNavigatorHomeKey,
            routes: [
              GoRoute(
                path: AppRoutes.home,
                name: 'home',
                builder: (context, state) => const HomeContentPage(),
              ),
            ],
          ),

          // Discover tab
          StatefulShellBranch(
            navigatorKey: _shellNavigatorDiscoverKey,
            routes: [
              GoRoute(
                path: AppRoutes.discover,
                name: 'discover',
                builder: (context, state) => const DiscoverPage(),
              ),
            ],
          ),

          // Search tab
          StatefulShellBranch(
            navigatorKey: _shellNavigatorSearchKey,
            routes: [
              GoRoute(
                path: AppRoutes.search,
                name: 'search',
                builder: (context, state) => const SearchPage(),
              ),
            ],
          ),

          // Watchlist tab
          StatefulShellBranch(
            navigatorKey: _shellNavigatorWatchlistKey,
            routes: [
              GoRoute(
                path: AppRoutes.watchlist,
                name: 'watchlist',
                builder: (context, state) => const WatchlistPage(),
              ),
            ],
          ),

          // Profile tab
          StatefulShellBranch(
            navigatorKey: _shellNavigatorProfileKey,
            routes: [
              GoRoute(
                path: AppRoutes.profile,
                name: 'profile',
                builder: (context, state) => const ProfilePage(),
              ),
            ],
          ),
        ],
      ),

      // Full-screen routes
      GoRoute(
        path: AppRoutes.movieDetail,
        name: 'movieDetail',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) {
          final slug = state.pathParameters['id']!;
          return MovieDetailPage(slug: slug);
        },
      ),

      GoRoute(
        path: AppRoutes.personDetail,
        name: 'personDetail',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) {
          final name = state.pathParameters['id'] ?? '';
          return PersonDetailPage(name: name);
        },
      ),

      GoRoute(
        path: AppRoutes.seeAll,
        name: 'seeAll',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) {
          final categoryName = state.pathParameters['category']!;
          final category = MovieCategory.values.firstWhere(
            (c) => c.name == categoryName,
            orElse: () => MovieCategory.newlyUpdated,
          );
          final title = state.uri.queryParameters['title'] ?? category.name;
          return SeeAllPage(title: title, category: category);
        },
      ),
    ],

    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 64, color: Colors.red),
            const SizedBox(height: 16),
            Text(
              'Page not found',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text(
              '${state.uri}',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: () => context.go(AppRoutes.home),
              child: const Text('Go Home'),
            ),
          ],
        ),
      ),
    ),
  );
});

// ---------------------------------------------------------------------------
// Bottom navigation scaffold with animated icon scale
// ---------------------------------------------------------------------------

class ScaffoldWithBottomNav extends StatelessWidget {
  const ScaffoldWithBottomNav({
    required this.navigationShell,
    super.key,
  });

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: _AnimatedBottomNav(
        currentIndex: navigationShell.currentIndex,
        onDestinationSelected: (index) {
          navigationShell.goBranch(
            index,
            initialLocation: index == navigationShell.currentIndex,
          );
        },
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Animated bottom navigation with scale effect on selected icon
// ---------------------------------------------------------------------------

class _AnimatedBottomNav extends StatelessWidget {
  const _AnimatedBottomNav({
    required this.currentIndex,
    required this.onDestinationSelected,
  });

  static const _gold = Color(0xFFC8A96E);
  static const _darkAbyss = Color(0xFF0F0F1E);

  final int currentIndex;
  final ValueChanged<int> onDestinationSelected;

  static const _icons = <({IconData icon, IconData selectedIcon})>[
    (icon: Icons.home_outlined, selectedIcon: Icons.home),
    (icon: Icons.explore_outlined, selectedIcon: Icons.explore),
    (icon: Icons.search_outlined, selectedIcon: Icons.search),
    (icon: Icons.bookmark_outline, selectedIcon: Icons.bookmark),
    (icon: Icons.person_outline, selectedIcon: Icons.person),
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final labels = [
      l10n.home,
      l10n.discover,
      l10n.search,
      l10n.watchlist,
      l10n.profile,
    ];

    return Container(
      decoration: BoxDecoration(
        color: _darkAbyss.withValues(alpha: 0.9),
        border: Border(
          top: BorderSide(
            color: Colors.white.withValues(alpha: 0.05),
            width: 0.5,
          ),
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(_icons.length, (index) {
              final item = _icons[index];
              final isSelected = currentIndex == index;

              return GestureDetector(
                onTap: () => onDestinationSelected(index),
                behavior: HitTestBehavior.opaque,
                child: SizedBox(
                  width: 64,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _AnimatedNavIcon(
                        icon: isSelected ? item.selectedIcon : item.icon,
                        isSelected: isSelected,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        labels[index],
                        style: GoogleFonts.dmSans(
                          fontSize: 10,
                          fontWeight:
                              isSelected ? FontWeight.w600 : FontWeight.w400,
                          color: isSelected
                              ? _gold
                              : Colors.white.withValues(alpha: 0.3),
                        ),
                      ),
                      const SizedBox(height: 4),
                      // Gold dot indicator for active tab
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        width: isSelected ? 4 : 0,
                        height: isSelected ? 4 : 0,
                        decoration: const BoxDecoration(
                          color: _gold,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

class _AnimatedNavIcon extends StatelessWidget {
  const _AnimatedNavIcon({
    required this.icon,
    required this.isSelected,
  });

  static const _gold = Color(0xFFC8A96E);

  final IconData icon;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 1.0, end: isSelected ? 1.15 : 1.0),
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeOutCubic,
      builder: (context, scale, child) {
        return Transform.scale(
          scale: scale,
          child: child,
        );
      },
      child: Icon(
        icon,
        size: 24,
        color: isSelected ? _gold : Colors.white.withValues(alpha: 0.3),
      ),
    );
  }
}
