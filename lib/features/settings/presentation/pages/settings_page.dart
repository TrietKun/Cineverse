import 'package:cached_network_image/cached_network_image.dart';
import 'package:firebase_auth/firebase_auth.dart' as fb;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hive/hive.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:cineverse/core/constants/app_constants.dart';
import 'package:cineverse/core/router/app_router.dart';
import 'package:cineverse/features/auth/presentation/providers/auth_provider.dart';
import 'package:cineverse/features/settings/presentation/providers/settings_provider.dart';
import 'package:cineverse/features/settings/presentation/widgets/accent_color_picker.dart';
import 'package:cineverse/features/settings/presentation/widgets/font_size_slider.dart';
import 'package:cineverse/features/settings/presentation/widgets/genre_bar_chart.dart';
import 'package:cineverse/features/settings/presentation/widgets/notification_time_row.dart';
import 'package:cineverse/features/settings/presentation/widgets/profile_card.dart';
import 'package:cineverse/features/settings/presentation/widgets/stats_mini_grid.dart';
import 'package:cineverse/features/settings/presentation/widgets/storage_usage_bar.dart';
import 'package:cineverse/features/settings/presentation/widgets/theme_picker.dart';
import 'package:cineverse/features/settings/presentation/widgets/video_quality_picker.dart';
import 'package:cineverse/shared/widgets/gold_toggle.dart';
import 'package:cineverse/shared/widgets/section_label.dart';
import 'package:cineverse/shared/widgets/setting_row.dart';
import 'package:cineverse/shared/widgets/settings_card.dart';

/// Returns true when the currently signed-in Firebase user authenticated
/// with email and password (i.e. not Google, not anonymous).
bool _isEmailPasswordUser() {
  final user = fb.FirebaseAuth.instance.currentUser;
  if (user == null) return false;
  return user.providerData.any((info) => info.providerId == 'password');
}

/// Cinematic settings page with all 10 configuration blocs.
class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  static const _darkAbyss = Color(0xFF0F0F1E);
  static const _darkInk = Color(0xFF1C1C2E);
  static const _gold = Color(0xFFC8A96E);
  static const _crimson = Color(0xFFE50914);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);
    final notifier = ref.read(settingsProvider.notifier);
    final isLoggedIn = ref.watch(isLoggedInProvider);
    final user = ref.watch(currentUserProvider);

    return Scaffold(
      backgroundColor: _darkAbyss,
      body: CustomScrollView(
        slivers: [
          // -- App Bar --
          SliverAppBar(
            backgroundColor: _darkAbyss,
            surfaceTintColor: Colors.transparent,
            iconTheme: const IconThemeData(color: Colors.white70),
            pinned: true,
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

          // -- Content --
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                // ============================================================
                // BLOC 1 - Profile Card
                // ============================================================
                if (isLoggedIn && user != null)
                  ProfileCard(
                    name: user.name,
                    email: '@${user.username}',
                    avatarUrl: user.avatarUrl,
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const _ProfilePageRouter(),
                      ),
                    ),
                  )
                else
                  _SignInButton(
                    onPressed: () => context.push(AppRoutes.login),
                  ),

                const SizedBox(height: 28),

                // ============================================================
                // BLOC 2 - Movie Stats (only when logged in)
                // ============================================================
                if (isLoggedIn) ...[
                  const SectionLabel(text: 'TH\u1ED0NG K\u00CA'),
                  const SizedBox(height: 8),
                  const StatsMiniGrid(
                    moviesCount: 0,
                    totalHours: 0,
                    avgRating: 0,
                  ),
                  const SizedBox(height: 14),
                  const GenreBarChart(
                    genrePercentages: {
                      'Action': 35,
                      'Drama': 28,
                      'Sci-Fi': 20,
                      'Horror': 17,
                    },
                  ),
                  const SizedBox(height: 28),
                ],

                // ============================================================
                // BLOC 3 - Appearance & Theme
                // ============================================================
                const SectionLabel(text: 'GIAO DI\u1EC6N'),
                const SizedBox(height: 8),
                SettingsCard(
                  margin: EdgeInsets.zero,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(12),
                      child: ThemePicker(
                        currentMode: settings.themeMode,
                        onChanged: notifier.setThemeMode,
                      ),
                    ),
                    SettingRow(
                      icon: Icons.palette_outlined,
                      label: 'Accent color',
                      description: settings.accentColor,
                      trailing: Icon(
                        Icons.chevron_right_rounded,
                        size: 18,
                        color: _gold.withValues(alpha: 0.5),
                      ),
                      onTap: () => _showAccentColorSheet(context, ref),
                    ),
                    SettingRow(
                      icon: Icons.animation_rounded,
                      label: 'Animations',
                      trailing: GoldToggle(
                        value: settings.animationsEnabled,
                        onChanged: (_) => notifier.toggleAnimations(),
                      ),
                    ),
                    SettingRow(
                      icon: Icons.blur_on_rounded,
                      label: 'Glass effects',
                      trailing: GoldToggle(
                        value: settings.glassEffectEnabled,
                        onChanged: (_) => notifier.toggleGlassEffect(),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 28),

                // ============================================================
                // BLOC 4 - Accessibility
                // ============================================================
                const SectionLabel(text: 'TR\u1EE2 N\u0102NG'),
                const SizedBox(height: 8),
                SettingsCard(
                  margin: EdgeInsets.zero,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(12),
                      child: FontSizeSlider(
                        value: settings.fontSize,
                        onChanged: notifier.setFontSize,
                      ),
                    ),
                    SettingRow(
                      icon: Icons.contrast_rounded,
                      label: 'High contrast',
                      trailing: GoldToggle(
                        value: settings.highContrast,
                        onChanged: (_) => notifier.toggleHighContrast(),
                      ),
                    ),
                    SettingRow(
                      icon: Icons.slow_motion_video_rounded,
                      label: 'Reduce motion',
                      trailing: GoldToggle(
                        value: settings.reduceMotion,
                        onChanged: (_) => notifier.toggleReduceMotion(),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 28),

                // ============================================================
                // BLOC 5 - Video & Playback
                // ============================================================
                const SectionLabel(text: 'VIDEO & PH\u00C1T L\u1EA0I'),
                const SizedBox(height: 8),
                SettingsCard(
                  margin: EdgeInsets.zero,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(12),
                      child: VideoQualityPicker(
                        currentQuality: settings.videoQuality,
                        onChanged: notifier.setVideoQuality,
                      ),
                    ),
                    SettingRow(
                      icon: Icons.wifi_rounded,
                      label: 'WiFi only',
                      trailing: GoldToggle(
                        value: settings.wifiOnlyVideo,
                        onChanged: (_) => notifier.toggleWifiOnlyVideo(),
                      ),
                    ),
                    SettingRow(
                      icon: Icons.play_circle_outline_rounded,
                      label: 'Auto play trailer',
                      trailing: GoldToggle(
                        value: settings.autoPlayTrailer,
                        onChanged: (_) => notifier.toggleAutoPlayTrailer(),
                      ),
                    ),
                    SettingRow(
                      icon: Icons.volume_off_rounded,
                      label: 'Mute by default',
                      trailing: GoldToggle(
                        value: settings.muteByDefault,
                        onChanged: (_) => notifier.toggleMuteByDefault(),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 28),

                // ============================================================
                // BLOC 6 - Notifications
                // ============================================================
                const SectionLabel(text: 'TH\u00D4NG B\u00C1O'),
                const SizedBox(height: 8),
                SettingsCard(
                  margin: EdgeInsets.zero,
                  children: [
                    SettingRow(
                      icon: Icons.fiber_new_rounded,
                      label: 'New releases',
                      trailing: GoldToggle(
                        value: settings.notifyNewRelease,
                        onChanged: (_) => notifier.toggleNotifyNewRelease(),
                      ),
                    ),
                    SettingRow(
                      icon: Icons.upcoming_rounded,
                      label: 'Upcoming',
                      trailing: GoldToggle(
                        value: settings.notifyUpcoming,
                        onChanged: (_) => notifier.toggleNotifyUpcoming(),
                      ),
                    ),
                    SettingRow(
                      icon: Icons.recommend_rounded,
                      label: 'Weekly recommendations',
                      trailing: GoldToggle(
                        value: settings.notifyWeeklyRec,
                        onChanged: (_) => notifier.toggleNotifyWeeklyRec(),
                      ),
                    ),
                    SettingRow(
                      icon: Icons.trending_up_rounded,
                      label: 'Trending',
                      trailing: GoldToggle(
                        value: settings.notifyTrending,
                        onChanged: (_) => notifier.toggleNotifyTrending(),
                      ),
                    ),
                    SettingRow(
                      icon: Icons.bookmark_outline_rounded,
                      label: 'Watchlist updates',
                      trailing: GoldToggle(
                        value: settings.notifyWatchlist,
                        onChanged: (_) => notifier.toggleNotifyWatchlist(),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 10,
                      ),
                      child: NotificationTimeRow(
                        startHour: settings.notifStartHour,
                        endHour: settings.notifEndHour,
                        onChanged: (start, end) {
                          notifier.setNotifStartHour(start);
                          notifier.setNotifEndHour(end);
                        },
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 28),

                // ============================================================
                // BLOC 7 - Account & Security (only when logged in)
                // ============================================================
                if (isLoggedIn) ...[
                  const SectionLabel(
                    text: 'T\u00C0I KHO\u1EA2N & B\u1EA2O M\u1EACT',
                  ),
                  const SizedBox(height: 8),
                  SettingsCard(
                    margin: EdgeInsets.zero,
                    children: [
                      // Only show Change Password for email/password users
                      // (not Google sign-in or anonymous)
                      if (_isEmailPasswordUser()) ...[
                        SettingRow(
                          icon: Icons.lock_outline_rounded,
                          label: 'Change password',
                          trailing: Icon(
                            Icons.chevron_right_rounded,
                            size: 18,
                            color: _gold.withValues(alpha: 0.5),
                          ),
                          onTap: () =>
                              context.push(AppRoutes.changePassword),
                        ),
                      ],
                      SettingRow(
                        icon: Icons.fingerprint_rounded,
                        label: 'Biometric',
                        trailing: GoldToggle(
                          value: settings.biometricEnabled,
                          onChanged: (_) => notifier.toggleBiometric(),
                        ),
                      ),
                      SettingRow(
                        icon: Icons.sync_rounded,
                        label: 'Auto sync TMDb',
                        trailing: GoldToggle(
                          value: settings.autoSyncTmdb,
                          onChanged: (_) => notifier.toggleAutoSyncTmdb(),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 28),
                ],

                // ============================================================
                // BLOC 8 - Language & Region
                // ============================================================
                const SectionLabel(
                  text: 'NG\u00D4N NG\u1EEE & KHU V\u1EF0C',
                ),
                const SizedBox(height: 8),
                SettingsCard(
                  margin: EdgeInsets.zero,
                  children: [
                    SettingRow(
                      icon: Icons.language_rounded,
                      label: 'App language',
                      description: settings.appLanguage == 'vi'
                          ? 'Ti\u1EBFng Vi\u1EC7t'
                          : 'English',
                      trailing: Icon(
                        Icons.chevron_right_rounded,
                        size: 18,
                        color: _gold.withValues(alpha: 0.5),
                      ),
                      onTap: () => _showLanguageSheet(context, ref),
                    ),
                    SettingRow(
                      icon: Icons.public_rounded,
                      label: 'Content region',
                      trailing: Text(
                        settings.contentRegion,
                        style: GoogleFonts.dmSans(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: _gold,
                        ),
                      ),
                      onTap: () => _showRegionSheet(context, ref),
                    ),
                    SettingRow(
                      icon: Icons.subtitles_outlined,
                      label: 'Subtitle language',
                      trailing: Text(
                        settings.subtitleLanguage == 'vi'
                            ? 'Ti\u1EBFng Vi\u1EC7t'
                            : 'English',
                        style: GoogleFonts.dmSans(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: _gold,
                        ),
                      ),
                      onTap: () => _showSubtitleSheet(context, ref),
                    ),
                  ],
                ),

                const SizedBox(height: 28),

                // ============================================================
                // BLOC 9 - Storage & Cache
                // ============================================================
                const SectionLabel(
                  text: 'B\u1ED8 NH\u1EDA & D\u1EEE LI\u1EC6U',
                ),
                const SizedBox(height: 8),
                SettingsCard(
                  margin: EdgeInsets.zero,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: StorageUsageBar(
                        usedMB: 128,
                        totalMB: 512,
                        onClearImages: () => _clearImageCache(context),
                        onClearData: () => _clearDataCache(context),
                        onClearAll: () async {
                          await _clearImageCache(context);
                          if (context.mounted) {
                            await _clearDataCache(context);
                          }
                        },
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 28),

                // ============================================================
                // BLOC 10 - About
                // ============================================================
                const SectionLabel(text: 'V\u1EC0 \u1EE8NG D\u1EE4NG'),
                const SizedBox(height: 8),
                SettingsCard(
                  margin: EdgeInsets.zero,
                  children: [
                    SettingRow(
                      icon: Icons.star_outline_rounded,
                      label: 'Rate app',
                      trailing: Icon(
                        Icons.open_in_new_rounded,
                        size: 16,
                        color: Colors.white.withValues(alpha: 0.3),
                      ),
                      onTap: () {
                        // Placeholder for App Store / Play Store URL
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('App Store link placeholder'),
                          ),
                        );
                      },
                    ),
                    SettingRow(
                      icon: Icons.mail_outline_rounded,
                      label: 'Send feedback',
                      trailing: Icon(
                        Icons.open_in_new_rounded,
                        size: 16,
                        color: Colors.white.withValues(alpha: 0.3),
                      ),
                      onTap: () {
                        launchUrl(
                          Uri.parse(
                            'mailto:support@cineverse.app'
                            '?subject=CineVerse Feedback',
                          ),
                          mode: LaunchMode.externalApplication,
                        );
                      },
                    ),
                    SettingRow(
                      icon: Icons.description_outlined,
                      label: 'Terms of service',
                      trailing: Icon(
                        Icons.open_in_new_rounded,
                        size: 16,
                        color: Colors.white.withValues(alpha: 0.3),
                      ),
                      onTap: () {
                        launchUrl(
                          Uri.parse('https://cineverse.app/terms'),
                          mode: LaunchMode.externalApplication,
                        );
                      },
                    ),
                    SettingRow(
                      icon: Icons.info_outline_rounded,
                      label: 'App version',
                      trailing: Text(
                        '1.0.0',
                        style: GoogleFonts.dmSans(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: Colors.white54,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 28),

                // ============================================================
                // Logout Button
                // ============================================================
                if (isLoggedIn)
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: () => _confirmLogout(context, ref),
                      icon: const Icon(Icons.logout_rounded, size: 18),
                      label: Text(
                        '\u0110\u0103ng xu\u1EA5t',
                        style: GoogleFonts.dmSans(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: _crimson,
                        side: const BorderSide(color: _crimson),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),

                const SizedBox(height: 40),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Bottom sheet: Accent Color
  // ---------------------------------------------------------------------------

  void _showAccentColorSheet(BuildContext context, WidgetRef ref) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: _darkInk,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 36,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'Accent Color',
                  style: GoogleFonts.playfairDisplay(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 24),
                Consumer(
                  builder: (context, innerRef, _) {
                    final current = innerRef.watch(
                      settingsProvider.select((s) => s.accentColor),
                    );
                    return AccentColorPicker(
                      currentColor: current,
                      onChanged: (color) {
                        innerRef
                            .read(settingsProvider.notifier)
                            .setAccentColor(color);
                      },
                    );
                  },
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        );
      },
    );
  }

  // ---------------------------------------------------------------------------
  // Bottom sheet: Language
  // ---------------------------------------------------------------------------

  void _showLanguageSheet(BuildContext context, WidgetRef ref) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: _darkInk,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 36,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'App Language',
                  style: GoogleFonts.playfairDisplay(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 20),
                _LanguageOption(
                  flag: '\uD83C\uDDFB\uD83C\uDDF3',
                  label: 'Ti\u1EBFng Vi\u1EC7t',
                  isActive:
                      ref.read(settingsProvider).appLanguage == 'vi',
                  onTap: () {
                    ref
                        .read(settingsProvider.notifier)
                        .setAppLanguage('vi');
                    Navigator.of(context).pop();
                  },
                ),
                const SizedBox(height: 8),
                _LanguageOption(
                  flag: '\uD83C\uDDEC\uD83C\uDDE7',
                  label: 'English',
                  isActive:
                      ref.read(settingsProvider).appLanguage == 'en',
                  onTap: () {
                    ref
                        .read(settingsProvider.notifier)
                        .setAppLanguage('en');
                    Navigator.of(context).pop();
                  },
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        );
      },
    );
  }

  // ---------------------------------------------------------------------------
  // Bottom sheet: Region
  // ---------------------------------------------------------------------------

  void _showRegionSheet(BuildContext context, WidgetRef ref) {
    final regions = ['US', 'VN', 'GB', 'JP', 'KR'];
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: _darkInk,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 36,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'Content Region',
                  style: GoogleFonts.playfairDisplay(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 16),
                ...regions.map(
                  (r) => ListTile(
                    title: Text(
                      r,
                      style: GoogleFonts.dmSans(color: Colors.white),
                    ),
                    trailing: ref.read(settingsProvider).contentRegion == r
                        ? const Icon(Icons.check_rounded, color: _gold)
                        : null,
                    onTap: () {
                      ref
                          .read(settingsProvider.notifier)
                          .setContentRegion(r);
                      Navigator.of(context).pop();
                    },
                  ),
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),
        );
      },
    );
  }

  // ---------------------------------------------------------------------------
  // Bottom sheet: Subtitle language
  // ---------------------------------------------------------------------------

  void _showSubtitleSheet(BuildContext context, WidgetRef ref) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: _darkInk,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 36,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'Subtitle Language',
                  style: GoogleFonts.playfairDisplay(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 20),
                _LanguageOption(
                  flag: '\uD83C\uDDFB\uD83C\uDDF3',
                  label: 'Ti\u1EBFng Vi\u1EC7t',
                  isActive:
                      ref.read(settingsProvider).subtitleLanguage == 'vi',
                  onTap: () {
                    ref
                        .read(settingsProvider.notifier)
                        .setSubtitleLanguage('vi');
                    Navigator.of(context).pop();
                  },
                ),
                const SizedBox(height: 8),
                _LanguageOption(
                  flag: '\uD83C\uDDEC\uD83C\uDDE7',
                  label: 'English',
                  isActive:
                      ref.read(settingsProvider).subtitleLanguage == 'en',
                  onTap: () {
                    ref
                        .read(settingsProvider.notifier)
                        .setSubtitleLanguage('en');
                    Navigator.of(context).pop();
                  },
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        );
      },
    );
  }

  // ---------------------------------------------------------------------------
  // Cache actions
  // ---------------------------------------------------------------------------

  Future<void> _clearImageCache(BuildContext context) async {
    await CachedNetworkImage.evictFromCache('');
    final provider = PaintingBinding.instance.imageCache;
    provider.clear();
    provider.clearLiveImages();
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Image cache cleared')),
      );
    }
  }

  Future<void> _clearDataCache(BuildContext context) async {
    try {
      final box = Hive.box(AppConstants.cacheBox);
      await box.clear();
    } catch (_) {
      // Box may not be open
    }
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Data cache cleared')),
      );
    }
  }

  // ---------------------------------------------------------------------------
  // Logout confirmation
  // ---------------------------------------------------------------------------

  Future<void> _confirmLogout(BuildContext context, WidgetRef ref) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: _darkInk,
        title: Text(
          '\u0110\u0103ng xu\u1EA5t',
          style: GoogleFonts.playfairDisplay(color: Colors.white),
        ),
        content: Text(
          'B\u1EA1n c\u00F3 ch\u1EAFc ch\u1EAFn mu\u1ED1n \u0111\u0103ng xu\u1EA5t? '
          'D\u1EEF li\u1EC7u watchlist s\u1EBD \u0111\u01B0\u1EE3c gi\u1EEF l\u1EA1i.',
          style: GoogleFonts.dmSans(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(
              'H\u1EE7y',
              style: GoogleFonts.dmSans(color: Colors.white54),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: TextButton.styleFrom(foregroundColor: _crimson),
            child: Text(
              '\u0110\u0103ng xu\u1EA5t',
              style: GoogleFonts.dmSans(color: _crimson),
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
// Sign In Button (shown when not logged in)
// ---------------------------------------------------------------------------

class _SignInButton extends StatelessWidget {
  const _SignInButton({required this.onPressed});

  final VoidCallback onPressed;

  static const _gold = Color(0xFFC8A96E);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: _gold.withValues(alpha: 0.07),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: _gold.withValues(alpha: 0.25),
            width: 0.5,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 54,
              height: 54,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFF1C1C2E),
                border: Border.all(
                  color: _gold.withValues(alpha: 0.3),
                  width: 2,
                ),
              ),
              child: Icon(
                Icons.person_outline_rounded,
                size: 26,
                color: _gold.withValues(alpha: 0.5),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Sign In',
                    style: GoogleFonts.dmSans(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Connect your TMDb account',
                    style: GoogleFonts.dmSans(
                      fontSize: 11,
                      color: Colors.white.withValues(alpha: 0.45),
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right_rounded,
              size: 20,
              color: _gold.withValues(alpha: 0.5),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Language Option Tile (used in bottom sheets)
// ---------------------------------------------------------------------------

class _LanguageOption extends StatelessWidget {
  const _LanguageOption({
    required this.flag,
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  final String flag;
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  static const _gold = Color(0xFFC8A96E);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: isActive
              ? _gold.withValues(alpha: 0.08)
              : Colors.white.withValues(alpha: 0.04),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isActive ? _gold : Colors.white.withValues(alpha: 0.08),
            width: isActive ? 1.0 : 0.5,
          ),
        ),
        child: Row(
          children: [
            Text(flag, style: const TextStyle(fontSize: 20)),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: GoogleFonts.dmSans(
                  fontSize: 14,
                  fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
                  color: isActive ? Colors.white : Colors.white70,
                ),
              ),
            ),
            if (isActive)
              const Icon(Icons.check_rounded, size: 18, color: _gold),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Profile Page Router (navigation target from profile card)
// ---------------------------------------------------------------------------

class _ProfilePageRouter extends StatelessWidget {
  const _ProfilePageRouter();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0F1E),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F0F1E),
        surfaceTintColor: Colors.transparent,
        iconTheme: const IconThemeData(color: Colors.white70),
        title: Text(
          'PROFILE',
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
          'Navigate to /profile via go_router',
          style: GoogleFonts.dmSans(color: Colors.white38),
        ),
      ),
    );
  }
}
