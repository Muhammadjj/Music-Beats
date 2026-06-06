import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:music_beats/core/local_storage/app_shared_preferences.dart';
import 'package:music_beats/export/export.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _logoController;
  late AnimationController _nameController;
  late AnimationController _waveController;

  @override
  void initState() {
    super.initState();

    // Logo Scale & Glow Animation
    _logoController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    //! App Name Fade & Scale Animation
    _nameController = AnimationController(
      duration: const Duration(milliseconds: 1800),
      vsync: this,
    );

    //! Waveform Animation
    _waveController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    )..repeat();

    //! Start animations in sequence
    _logoController.forward();
    Future.delayed(const Duration(milliseconds: 300), () {
      if (mounted) _nameController.forward();
    });

    //! Navigate after splash duration based on auth state
    Future.delayed(const Duration(seconds: 4), () {
      if (mounted) {
        _navigateBasedOnAuthState();
      }
    });
  }

  ///! Navigate based on authentication state
  void _navigateBasedOnAuthState() {
    final isLoggedIn = AppSharedPreferences.isLoggedIn();
    final isOnBoardingCompleted = AppSharedPreferences.isOnBoardingCompleted();

    if (isLoggedIn) {
      //* User already logged (in → Go) to Library
      context.goNamed(AppRoute.library);
    } else if (isOnBoardingCompleted) {
      //* Onboarding done, but not logged (in → Go) to Login
      context.goNamed(AppRoute.login);
    } else {
      //* First time (user → Go) to Onboarding
      context.goNamed(AppRoute.onBoarding);
    }
  }

  @override
  void dispose() {
    _logoController.dispose();
    _nameController.dispose();
    _waveController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF1a0f2e), // Deep Purple
              Color(0xFF0d051f), // Deep Black
              Color(0xFF16213e), // Deep Blue-Purple
            ],
            stops: [0.0, 0.5, 1.0],
          ),
        ),
        child: Stack(
          children: [
            /// Animated Waveform Background
            Positioned.fill(
              child: _buildWaveformBackground(),
            ),

            /// Content Layer
            SafeArea(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  /// Top Spacer
                  SizedBox(height: 80.h),

                  /// Center Content
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        /// Glowing Logo with Animation
                        ScaleTransition(
                          scale: Tween<double>(begin: 0.5, end: 1.0).animate(
                            CurvedAnimation(
                              parent: _logoController,
                              curve: Curves.elasticOut,
                            ),
                          ),
                          child: Container(
                            width: 120.w,
                            height: 120.w,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              boxShadow: [
                                // Glow Effect
                                BoxShadow(
                                  color: const Color(
                                    0xFF6366f1,
                                  ).withValues(alpha: 0.6),
                                  blurRadius: 40.r,
                                  spreadRadius: 10.r,
                                  offset: Offset.zero,
                                ),
                                // Secondary Glow
                                BoxShadow(
                                  color: const Color(
                                    0xFF8b5cf6,
                                  ).withValues(alpha: 0.3),
                                  blurRadius: 60.r,
                                  spreadRadius: 20.r,
                                  offset: Offset.zero,
                                ),
                              ],
                              gradient: const RadialGradient(
                                colors: [
                                  Color(0xFF6366f1),
                                  Color(0xFF4f46e5),
                                ],
                              ),
                            ),
                            child: Center(
                              child: Icon(
                                LucideIcons.music,
                                size: 70.sp,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 60.h),

                        /// App Name with Fade & Scale
                        FadeTransition(
                          opacity: Tween<double>(begin: 0, end: 1).animate(
                            CurvedAnimation(
                              parent: _nameController,
                              curve: Curves.easeIn,
                            ),
                          ),
                          child: ScaleTransition(
                            scale: Tween<double>(begin: 0.8, end: 1).animate(
                              CurvedAnimation(
                                parent: _nameController,
                                curve: Curves.easeOut,
                              ),
                            ),
                            child: Column(
                              children: [
                                Text(
                                  'Music Beats',
                                  style: TextStyle(
                                    fontSize: 48.sp,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                    fontFamily: 'Unageo',
                                    letterSpacing: 2.w,
                                    shadows: [
                                      Shadow(
                                        color: const Color(
                                          0xFF6366f1,
                                        ).withValues(alpha: 0.5),
                                        blurRadius: 10.r,
                                        offset: const Offset(0, 2),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(height: 8.h),

                                /// Tagline
                                Text(
                                  'Feel the Beat',
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.white.withValues(alpha: 0.7),
                                    fontFamily: 'ReThink-Sans',
                                    letterSpacing: 1,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  /// Bottom Loading Indicator
                  Padding(
                    padding: EdgeInsets.only(bottom: 60.h),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        /// Animated Loading Dots
                        SizedBox(
                          height: 40.h,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: List.generate(3, (index) {
                              return ScaleTransition(
                                scale: Tween<double>(begin: 0.7, end: 1.0)
                                    .animate(
                                      CurvedAnimation(
                                        parent: _waveController,
                                        curve: Interval(
                                          index * 0.33,
                                          (index + 1) * 0.33,
                                          curve: Curves.easeInOut,
                                        ),
                                      ),
                                    ),
                                child: Container(
                                  margin: EdgeInsets.symmetric(horizontal: 6.w),
                                  width: 10.w,
                                  height: 10.w,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: const Color(0xFF6366f1),
                                    boxShadow: [
                                      BoxShadow(
                                        color: const Color(
                                          0xFF6366f1,
                                        ).withValues(alpha: 0.5),
                                        blurRadius: 10.r,
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            }),
                          ),
                        ),
                        SizedBox(height: 20.h),

                        /// Loading Text
                        Text(
                          'Loading your music...',
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: Colors.white.withValues(alpha: 0.6),
                            fontFamily: 'ReThink-Sans',
                            letterSpacing: 0.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Waveform Background Animation
  Widget _buildWaveformBackground() {
    return CustomPaint(
      painter: WaveformPainter(
        animation: _waveController,
      ),
      size: Size.infinite,
    );
  }
}

//! Custom Painter for Animated Waveform
class WaveformPainter extends CustomPainter {
  WaveformPainter({required this.animation}) : super(repaint: animation);
  final Animation<double> animation;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawAnimatedWaveform(animation: animation, size: size);
  }

  @override
  bool shouldRepaint(WaveformPainter oldDelegate) => true;
}
