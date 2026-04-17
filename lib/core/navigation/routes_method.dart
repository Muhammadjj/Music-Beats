part of 'navigation.dart';

/// ! GoRouter Configuration - Centralized Route Management with StatefulShell

final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _homeNavigatorKey = GlobalKey<NavigatorState>();
final _searchNavigatorKey = GlobalKey<NavigatorState>();
final _libraryNavigatorKey = GlobalKey<NavigatorState>();
final _offlineNavigatorKey = GlobalKey<NavigatorState>();
final _profileNavigatorKey = GlobalKey<NavigatorState>();
final _settingNavigationKey = GlobalKey<NavigatorState>();
final _musicPlayerNavigationKey = GlobalKey<NavigatorState>();

final GoRouter appRouter = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: '/splash',
  debugLogDiagnostics: true,
  routes: <RouteBase>[
    // ! Splash Route - Fade Transition
    GoRoute(
      path: '/splash',
      name: AppRoute.splash,
      pageBuilder: (context, state) => PageTransitions.fadeTransition(
        context: context,
        state: state,
        child: const SplashScreen(),
      ),
    ),
    // ! Login Route - Slide from Right
    GoRoute(
      path: '/',
      name: AppRoute.login,
      pageBuilder: (context, state) => PageTransitions.slideRightTransition(
        context: context,
        state: state,
        child: const LoginMusicBeatsScreen(),
      ),
    ),

    // ! Sign Up Route - Slide from Bottom
    GoRoute(
      path: '/signup',
      name: AppRoute.signUp,
      pageBuilder: (context, state) => PageTransitions.slideBottomTransition(
        context: context,
        state: state,
        child: const SignUpScreenMusicBeats(),
      ),
    ),

    // ! OnBoarding Route - Fade + Scale Transition
    GoRoute(
      path: '/onboarding',
      name: AppRoute.onBoarding,
      pageBuilder: (context, state) => PageTransitions.fadeScaleTransition(
        context: context,
        state: state,
        child: const OnBoardingMusicScreen(),
      ),
    ),

    // ! Music Player Route - Slide Bottom + Fade
    GoRoute(
      path: '/musicPlayer',
      name: AppRoute.musicPlayer,
      pageBuilder: (context, state) =>
          PageTransitions.slideBottomFadeTransition(
            context: context,
            state: state,
            child: const MusicPlayerScreen(),
          ),
    ),

    // ! Main Shell with Bottom Navigation - All tabs with nested routes
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return BottomBarMusicApp(navigationShell: navigationShell);
      },
      branches: [
        // ! Branch 0: Home Tab - Fade Transition
        StatefulShellBranch(
          navigatorKey: _homeNavigatorKey,
          routes: [
            GoRoute(
              path: '/home',
              name: AppRoute.home,
              pageBuilder: (context, state) => PageTransitions.fadeTransition(
                context: context,
                state: state,
                child: const HomeScreenMusicBeats(),
              ),
            ),
          ],
        ),

        // ! Branch 1: Search Tab - Slide from Left
        StatefulShellBranch(
          navigatorKey: _searchNavigatorKey,
          routes: [
            GoRoute(
              path: '/search',
              name: AppRoute.search,
              pageBuilder: (context, state) =>
                  PageTransitions.slideLeftTransition(
                    context: context,
                    state: state,
                    child: const SearchScreen(),
                  ),
            ),
          ],
        ),

        // ! Branch 2: Library Tab - Scale Transition
        StatefulShellBranch(
          navigatorKey: _libraryNavigatorKey,
          routes: [
            GoRoute(
              path: '/library',
              name: AppRoute.library,
              pageBuilder: (context, state) => PageTransitions.scaleTransition(
                context: context,
                state: state,
                child: const LibraryMusicBeatsScreen(),
              ),
            ),
          ],
        ),

        // ! Branch 3: Offline Tab - Fade Transition
        StatefulShellBranch(
          navigatorKey: _offlineNavigatorKey,
          routes: [
            GoRoute(
              path: '/offline',
              name: AppRoute.offline,
              pageBuilder: (context, state) => PageTransitions.fadeTransition(
                context: context,
                state: state,
                child: const OfflineMusicScreen(),
              ),
            ),
          ],
        ),

        // ! Branch 4: Profile Tab with nested EditProfile route
        StatefulShellBranch(
          navigatorKey: _profileNavigatorKey,
          routes: [
            GoRoute(
              path: '/profile',
              name: AppRoute.profile,
              pageBuilder: (context, state) => PageTransitions.fadeTransition(
                context: context,
                state: state,
                child: const ProfileMusicScreen(),
              ),
              routes: [
                // ! Edit Profile Route - Slide from Right
                GoRoute(
                  path: 'editProfile',
                  name: AppRoute.editProfile,
                  pageBuilder: (context, state) {
                    final profile = state.extra as AuthSignUpRequestModel?;
                    if (profile == null) {
                      return PageTransitions.fadeTransition(
                        context: context,
                        state: state,
                        child: Scaffold(
                          appBar: AppBar(title: const Text('Error')),
                          body: const Center(
                            child: Text('Profile data not found'),
                          ),
                        ),
                      );
                    }
                    return PageTransitions.slideRightTransition(
                      context: context,
                      state: state,
                      child: EditProfileScreen(profile: profile),
                    );
                  },
                ),
              ],
            ),
          ],
        ),

        // ! Setting Screen Route - Slide from Left
        StatefulShellBranch(
          navigatorKey: _settingNavigationKey,
          routes: [
            GoRoute(
              path: '/settings',
              name: AppRoute.settings,
              pageBuilder: (context, state) =>
                  PageTransitions.slideLeftTransition(
                    context: context,
                    state: state,
                    child: const SettingMusicBeatsScreen(),
                  ),
            ),
          ],
        ),
      ],
    ),
  ],

  // ! Error Handler
  errorBuilder: (context, state) => Scaffold(
    body: Center(
      child: Text('Route Error: ${state.error}'),
    ),
  ),
);

/// ============================================================================
/// ! GoRouter Navigation Helper Methods
/// ============================================================================

class GoRouterHelper {
  /// Navigate to Sign Up Screen
  static void goToSignUp(BuildContext context) {
    context.goNamed(AppRoute.signUp);
  }

  /// Navigate to Login Screen
  static void goToLogin(BuildContext context) {
    context.goNamed(AppRoute.login);
  }

  /// Navigate to OnBoarding Screen
  static void goToOnBoarding(BuildContext context) {
    context.goNamed(AppRoute.onBoarding);
  }

  /// Navigate to Home Screen
  static void goToHome(BuildContext context) {
    context.goNamed(AppRoute.home);
  }

  /// Go Back
  static void goBack(BuildContext context) {
    if (context.canPop()) {
      context.pop();
    }
  }

  /// Replace current route with new route
  static void replaceWithSignUp(BuildContext context) {
    context.goNamed(AppRoute.signUp);
  }

  static void replaceWithLogin(BuildContext context) {
    context.goNamed(AppRoute.login);
  }

  static void replaceWithHome(BuildContext context) {
    context.goNamed(AppRoute.home);
  }
}
