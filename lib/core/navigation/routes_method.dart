part of 'navigation.dart';

/// ============================================================================
/// ! GoRouter Configuration - Centralized Route Management with StatefulShell
/// ==============================================================================

final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _homeNavigatorKey = GlobalKey<NavigatorState>();
final _searchNavigatorKey = GlobalKey<NavigatorState>();
final _libraryNavigatorKey = GlobalKey<NavigatorState>();
final _offlineNavigatorKey = GlobalKey<NavigatorState>();
final _profileNavigatorKey = GlobalKey<NavigatorState>();

final GoRouter appRouter = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: '/splash',
  debugLogDiagnostics: true,
  routes: <RouteBase>[
    // ! Splash Route
    GoRoute(
      path: '/splash',
      name: AppRoute.splash,
      builder: (context, state) {
        return const SplashScreen();
      },
    ),
    // ! Login Route
    GoRoute(
      path: '/',
      name: AppRoute.login,
      builder: (context, state) {
        return const LoginMusicBeatsScreen();
      },
    ),

    // ! Sign Up Route
    GoRoute(
      path: '/signup',
      name: AppRoute.signUp,
      builder: (context, state) {
        return const SignUpScreenMusicBeats();
      },
    ),

    // ! OnBoarding Route
    GoRoute(
      path: '/onboarding',
      name: AppRoute.onBoarding,
      builder: (context, state) {
        return const OnBoardingMusicScreen();
      },
    ),

    // ! Setting Screen Route
    GoRoute(
      path: '/settings',
      name: AppRoute.settings,
      builder: (context, state) {
        return const SettingMusicBeatsScreen();
      },
    ),

    // ! Music Player Route
    GoRoute(
      path: '/musicPlayer',
      name: AppRoute.musicPlayer,
      builder: (context, state) {
        return const MusicPlayerScreen();
      },
    ),

    // ! Top Charts Route
    GoRoute(
      path: '/topCharts',
      name: AppRoute.topCharts,
      builder: (context, state) {
        return const TopChartsScreen();
      },
    ),

    // ! Main Shell with Bottom Navigation - All tabs with nested routes
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return BottomBarMusicApp(navigationShell: navigationShell);
      },
      branches: [
        // ! Branch 0: Home Tab
        StatefulShellBranch(
          navigatorKey: _homeNavigatorKey,
          routes: [
            GoRoute(
              path: '/home',
              name: AppRoute.home,
              builder: (context, state) {
                return const HomeScreenMusicBeats();
              },
            ),
          ],
        ),

        // ! Branch 1: Search Tab
        StatefulShellBranch(
          navigatorKey: _searchNavigatorKey,
          routes: [
            GoRoute(
              path: '/search',
              name: AppRoute.search,
              builder: (context, state) {
                return const SearchScreen();
              },
            ),
          ],
        ),

        // ! Branch 2: Library Tab
        StatefulShellBranch(
          navigatorKey: _libraryNavigatorKey,
          routes: [
            GoRoute(
              path: '/library',
              name: AppRoute.library,
              builder: (context, state) {
                return const LibraryMusicBeatsScreen();
              },
            ),
          ],
        ),

        // ! Branch 3: Offline Tab
        StatefulShellBranch(
          navigatorKey: _offlineNavigatorKey,
          routes: [
            GoRoute(
              path: '/offline',
              name: AppRoute.offline,
              builder: (context, state) {
                return const OfflineMusicScreen();
              },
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
              builder: (context, state) {
                return const ProfileMusicScreen();
              },
              routes: [
                // ! Edit Profile Route (nested under Profile - bottom nav stays visible)
                GoRoute(
                  path: 'editProfile',
                  name: AppRoute.editProfile,
                  builder: (context, state) {
                    final profile = state.extra as SignUpRequestModel?;
                    if (profile == null) {
                      return Scaffold(
                        appBar: AppBar(title: const Text('Error')),
                        body: const Center(
                          child: Text('Profile data not found'),
                        ),
                      );
                    }
                    return EditProfileScreen(profile: profile);
                  },
                ),
              ],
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
