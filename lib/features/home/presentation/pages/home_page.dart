import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import 'home_content_page.dart';

/// Root page with bottom navigation containing five tabs:
/// Home, Discover, Search, Watchlist, and Settings.
///
/// Uses [IndexedStack] to maintain each tab's state when switching.
/// Placeholder widgets are used for tabs not yet implemented.
class HomePage extends HookConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentIndex = useState(0);

    // Cinematic design uses dark palette regardless of system theme.
    final colors = AppColors.dark;

    final pages = [
      const HomeContentPage(),
      _PlaceholderTab(label: AppStrings.discover),
      _PlaceholderTab(label: AppStrings.search),
      _PlaceholderTab(label: AppStrings.watchlist),
      _PlaceholderTab(label: AppStrings.settings),
    ];

    return Scaffold(
      backgroundColor: colors.background,
      body: IndexedStack(
        index: currentIndex.value,
        children: pages,
      ),
      bottomNavigationBar: Theme(
        data: Theme.of(context).copyWith(
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
        ),
        child: BottomNavigationBar(
          currentIndex: currentIndex.value,
          onTap: (index) => currentIndex.value = index,
          type: BottomNavigationBarType.fixed,
          backgroundColor: AppColors.darkInk,
          selectedItemColor: AppColors.gold,
          unselectedItemColor: Colors.white54,
          selectedLabelStyle: AppTypography.labelSmall(
            color: AppColors.gold,
          ),
          unselectedLabelStyle: AppTypography.labelSmall(
            color: Colors.white54,
          ),
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home),
              label: AppStrings.home,
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.explore_outlined),
              activeIcon: Icon(Icons.explore),
              label: AppStrings.discover,
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.search_outlined),
              activeIcon: Icon(Icons.search),
              label: AppStrings.search,
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.bookmark_outline),
              activeIcon: Icon(Icons.bookmark),
              label: AppStrings.watchlist,
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.settings_outlined),
              activeIcon: Icon(Icons.settings),
              label: AppStrings.settings,
            ),
          ],
        ),
      ),
    );
  }
}

/// Temporary placeholder for unimplemented tabs.
class _PlaceholderTab extends StatelessWidget {
  const _PlaceholderTab({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkAbyss,
      body: Center(
        child: Text(
          label,
          style: AppTypography.headlineSmall(color: Colors.white54),
        ),
      ),
    );
  }
}
