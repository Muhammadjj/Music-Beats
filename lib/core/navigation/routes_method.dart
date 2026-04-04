part of 'navigation.dart';

/// ============================================================================
/// ! GoRouter Configuration - Centralized Route Management
/// ============================================================================

final GoRouter appRouter = GoRouter(
  initialLocation: '/onboarding',
  debugLogDiagnostics: true,
  navigatorKey: NavigationHelper.navigatorKey,
  routes: <RouteBase>[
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

    // ! Bottom Navigation Bar Route
    GoRoute(
      path: '/bottomBar',
      name: AppRoute.bottomBar,
      builder: (context, state) {
        return const BottomBarMusicApp();
      },
    ),

    // ! Home Route
    GoRoute(
      path: '/home',
      name: AppRoute.home,
      builder: (context, state) {
        // return const Placeholder(color: AppColors.rain, strokeWidth: 1);
        return const BottomBarMusicApp();
      },
    ),

    // ! Setting Screen Route
    GoRoute(
      path: '/settings',
      name: AppRoute.settings,
      builder: (context, state) {
        return const SettingMusicBeatsScreen(); // Shows settings screen
      },
    ),

    // ! Edit Profile Route
    GoRoute(
      path: '/editProfile',
      name: AppRoute.editProfile,
      builder: (context, state) {
        final profile = state.extra as SignUpRequestModel;
        return EditProfileScreen(profile: profile);
      },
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
