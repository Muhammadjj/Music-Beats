import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:music_beats/core/local_storage/app_shared_preferences.dart';
import 'package:music_beats/core/network/export.dart';
import 'package:music_beats/export/export.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/profile_music/domain/profile_provider_injection.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/profile_music/presentation/notifier/profile_state.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/profile_music/presentation/widget/widget.dart';
import 'package:music_beats/feature/music_player/domain/music_player_provider.dart';
import 'package:music_beats/feature/skelton/providers/global_playlist_provider.dart';

class ProfileMusicScreen extends ConsumerStatefulWidget {
  const ProfileMusicScreen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _ProfileMusicScreenState();
}

class _ProfileMusicScreenState extends ConsumerState<ProfileMusicScreen> {
  @override
  void initState() {
    super.initState();
    // Fetch profile when screen loads
    _fetchProfile();
  }

  void _fetchProfile() {
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        await ref
            .read(profileNotifierProvider.notifier)
            .fetchUserProfile(user.uid);
      });
    }
  }

  Future<void> _clearSessionAndState() async {
    // Stop audio and clear in-memory player state.
    await ref.read(musicPlayerProvider.notifier).stop();
    ref.read(globalPlaylistProvider.notifier).clear();

    // Clear persisted auth/session and cached API payloads.
    await AppSharedPreferences.clearUserData();
    await AppSharedPreferences.clearCachedServingAreas();
    await AppSharedPreferences.clearAllCachedServingUnits();
    await AppSharedPreferences.clearCachedProductCategories();

    // Reset Riverpod providers to initial state for next login session.
    ref.invalidate(profileNotifierProvider);
    ref.invalidate(globalPlaylistProvider);
    ref.invalidate(musicPlayerProvider);
    ref.invalidate(tokenProvider);
  }

  Future<void> _handleLogout(BuildContext context) async {
    final theme = Theme.of(context);

    final shouldLogout = await showDialog<bool>(
      context: context,
      barrierDismissible: true,
      builder: (dialogContext) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
        ),
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 8,
        title: Text(
          'Logout',
          style: theme.textTheme.titleLarge,
        ),
        content: SizedBox(
          width: double.maxFinite,
          child: Text(
            'Are you sure you want to logout?',
            style: theme.textTheme.bodyMedium,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(
              'Cancel',
              style: TextStyle(
                color: theme.colorScheme.primary,
              ),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(
              'Logout',
              style: TextStyle(
                color: theme.colorScheme.error,
              ),
            ),
          ),
        ],
      ),
    );

    if (shouldLogout == true && context.mounted) {
      try {
        await FirebaseAuth.instance.signOut();
        try {
          await GoogleSignIn.instance.signOut();
        } catch (_) {
          // Ignore Google session cleanup failure and continue app logout.
        }
        await _clearSessionAndState();

        if (context.mounted) {
          context.goNamed(AppRoute.login);
        }
      } catch (e) {
        if (context.mounted) {
          CustomSnackbarWidget.showErrorSnackbar(
            context: context,
            message: 'Logout failed: $e',
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final profileState = ref.watch(profileNotifierProvider);

    return Scaffold(
      body: _buildContent(theme, profileState),
    );
  }

  Widget _buildContent(ThemeData theme, ProfileState profileState) {
    if (profileState is ProfileLoading) {
      return CustomScrollView(
        slivers: [
          // Custom App Bar
          const CustomAppBar(
            title: 'Profile',
            automaticallyImplyLeading: false,
          ),

          // Shimmer loaders
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(16.w),
              child: const ProfileHeaderShimmer(),
            ),
          ),
          SliverToBoxAdapter(child: SizedBox(height: 16.h)),

          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: const ProfileInfoShimmer(),
            ),
          ),
          SliverToBoxAdapter(child: SizedBox(height: 16.h)),

          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: const ProfileBioShimmer(),
            ),
          ),
          SliverToBoxAdapter(child: SizedBox(height: 16.h)),

          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: const ProfileMusicPreferencesShimmer(),
            ),
          ),
        ],
      );
    }

    if (profileState is ProfileError) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              LucideIcons.alertCircle,
              size: 48.sp,
              color: theme.colorScheme.error,
            ),
            SizedBox(height: 16.h),
            AutoSizeText(
              'Failed to load profile',
              style: theme.textTheme.titleMedium,
            ),
            SizedBox(height: 8.h),
            AutoSizeText(
              profileState.message,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.textTheme.bodySmall?.color?.withValues(alpha: 0.7),
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 24.h),
            ProfileActionButton(
              label: 'Retry',
              icon: Icons.refresh,
              onPressed: _fetchProfile,
              backgroundColor: theme.colorScheme.primary,
            ),
          ],
        ),
      );
    }

    if (profileState is ProfileLoaded) {
      final profile = profileState.profile;

      return CustomScrollView(
        slivers: [
          // ====================== APP BAR ======================
          CustomAppBar(
            title: 'Profile',
            automaticallyImplyLeading: false,
            actions: [
              IconButton(
                icon: Icon(
                  LucideIcons.edit,
                  color: theme.colorScheme.primary,
                ),
                onPressed: () {
                  context.pushNamed(
                    AppRoute.editProfile,
                    extra: profile,
                  );
                },
              ),
            ],
          ),

          //! PROFILE HEADER
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(16.w),
              child: ProfileHeaderCard(
                profile: profile,
                onEditTap: () {
                  context.pushNamed(
                    AppRoute.editProfile,
                    extra: profile,
                  );
                },
              ),
            ),
          ),

          //! PROFILE INFO
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: ProfileInfoCard(profile: profile),
            ),
          ),
          SliverToBoxAdapter(child: SizedBox(height: 16.h)),

          //! PROFILE BIO
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: ProfileBioCard(profile: profile),
            ),
          ),
          SliverToBoxAdapter(child: SizedBox(height: 16.h)),

          //! MUSIC PREFERENCES
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: ProfileMusicPreferencesCard(profile: profile),
            ),
          ),
          SliverToBoxAdapter(child: SizedBox(height: 24.h)),

          //! ACTION BUTTONS
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Column(
                children: [
                  ProfileActionButton(
                    label: 'Logout',
                    icon: LucideIcons.logOut,
                    onPressed: () => _handleLogout(context),
                    backgroundColor: theme.colorScheme.error,
                  ),
                  Consumer(
                    builder: (context, myType, child) {
                      final globalPlaylistSpace = ref.watch(
                        globalPlaylistProvider,
                      );
                      return SizedBox(
                        height: globalPlaylistSpace.isNotEmpty ? 80.h : 10.h,
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      );
    }

    return const SizedBox.expand(
      child: CenterMusicLoading(size: 50),
    );
  }
}
