import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:music_beats/core/network/export.dart';
import 'package:music_beats/export/export.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/profile_music/domain/profile_provider_injection.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/profile_music/presentation/notifier/profile_state.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/profile_music/presentation/widget/widget.dart';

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

  Future<void> _handleLogout(BuildContext context) async {
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
        ),
        title: Text(
          'Logout',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        content: Text(
          'Are you sure you want to logout?',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(
              'Cancel',
              style: TextStyle(
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(dialogContext);
              try {
                await FirebaseAuth.instance.signOut();
                if (context.mounted) {
                  context.pushReplacementNamed(AppRoute.login);
                }
              } on Failure catch (e) {
                if (context.mounted) {
                  CustomSnackbarWidget.showErrorSnackbar(
                    context: context,
                    message: 'Logout failed: ${e.message}',
                  );
                }
              }
            },
            child: Text(
              'Logout',
              style: TextStyle(
                color: Theme.of(context).colorScheme.error,
              ),
            ),
          ),
        ],
      ),
    );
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
      return Center(
        child: CircularProgressIndicator.adaptive(
          valueColor: AlwaysStoppedAnimation<Color>(
            theme.colorScheme.primary,
          ),
        ),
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
            Text(
              'Failed to load profile',
              style: theme.textTheme.titleMedium,
            ),
            SizedBox(height: 8.h),
            Text(
              profileState.message,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.textTheme.bodySmall?.color?.withOpacity(0.7),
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
          SliverAppBar(
            expandedHeight: 220.h,
            floating: false,
            pinned: true,
            automaticallyImplyLeading: false,
            backgroundColor: theme.scaffoldBackgroundColor,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      theme.colorScheme.primary.withOpacity(0.1),
                      theme.colorScheme.secondary.withOpacity(0.05),
                    ],
                  ),
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 16.h,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        'Profile',
                        style: theme.textTheme.headlineLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // ====================== PROFILE HEADER ======================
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

          // ====================== PROFILE INFO ======================
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: ProfileInfoCard(profile: profile),
            ),
          ),
          SliverToBoxAdapter(child: SizedBox(height: 16.h)),

          // ====================== PROFILE BIO ======================
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: ProfileBioCard(profile: profile),
            ),
          ),
          SliverToBoxAdapter(child: SizedBox(height: 16.h)),

          // ====================== MUSIC PREFERENCES ======================
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: ProfileMusicPreferencesCard(profile: profile),
            ),
          ),
          SliverToBoxAdapter(child: SizedBox(height: 24.h)),

          // ====================== ACTION BUTTONS ======================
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
                  SizedBox(height: 20.h),
                ],
              ),
            ),
          ),
        ],
      );
    }

    return SizedBox.expand(
      child: Center(
        child: CircularProgressIndicator.adaptive(
          valueColor: AlwaysStoppedAnimation<Color>(
            theme.colorScheme.primary,
          ),
        ),
      ),
    );
  }
}
