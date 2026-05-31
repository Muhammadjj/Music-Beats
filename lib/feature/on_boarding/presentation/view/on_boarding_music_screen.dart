import 'dart:ui' as ui;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:music_beats/export/export.dart';
import 'package:music_beats/feature/on_boarding/domain/entities/model/on_boarding_entity.dart';
import 'package:music_beats/feature/on_boarding/presentation/provider/on_boarding_provider.dart';

class OnBoardingMusicScreen extends ConsumerStatefulWidget {
  const OnBoardingMusicScreen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _OnBoardingMusicScreenState();
}

class _OnBoardingMusicScreenState extends ConsumerState<OnBoardingMusicScreen>
    with TickerProviderStateMixin {
  late PageController _pageController;
  late AnimationController _fadeController;
  late AnimationController _slideController;
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _fadeController.forward();
    _slideController.forward();
  }

  @override
  void dispose() {
    _pageController.dispose();
    _fadeController.dispose();
    _slideController.dispose();
    super.dispose();
  }

  Future<void> _completeOnBoarding() async {
    await ref.read(onBoardingNotifierProvider.notifier).completeOnBoarding();
    final isCompleted = ref.read(onBoardingNotifierProvider).isCompleted;

    if (mounted && isCompleted) {
      context.goNamed(AppRoute.login);
      return;
    }

    if (mounted && !isCompleted) {
      CustomSnackbarWidget.showErrorSnackbar(
        context: context,
        message: 'Unable to save onboarding status. Please try again.',
      );
    }
  }

  void _nextPage() {
    _pageController.nextPage(
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final onBoardingState = ref.watch(onBoardingNotifierProvider);
    final pages = onBoardingState.pages;
    final isLoading = onBoardingState.isLoading;

    if (isLoading) {
      return Scaffold(
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Theme.of(context).scaffoldBackgroundColor,
                Theme.of(
                  context,
                ).scaffoldBackgroundColor.withValues(alpha: 0.8),
              ],
            ),
          ),
          child: const CenterMusicLoading(size: 50),
        ),
      );
    }

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Theme.of(context).scaffoldBackgroundColor,
              Theme.of(context).scaffoldBackgroundColor.withValues(alpha: 0.8),
            ],
          ),
        ),
        child: Stack(
          children: [
            // Page View with Smooth Transitions
            PageView.builder(
              controller: _pageController,
              onPageChanged: (index) {
                setState(() => _currentIndex = index);
                _fadeController.reset();
                _fadeController.forward();
              },
              itemCount: pages.isEmpty ? 0 : pages.length,
              itemBuilder: (context, index) {
                final page = pages[index];
                return _buildOnBoardingPage(page);
              },
            ),

            // Bottom Navigation with Animations
            Positioned(
              bottom: 40.h,
              left: 20.w,
              right: 20.w,
              child: FadeTransition(
                opacity: Tween<double>(begin: 0, end: 1).animate(
                  CurvedAnimation(
                    parent: _slideController,
                    curve: Curves.easeIn,
                  ),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Animated Indicators
                    AnimatedBuilder(
                      animation: _pageController,
                      builder: (context, child) {
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(
                            pages.isEmpty ? 0 : pages.length,
                            (index) => AnimatedContainer(
                              duration: const Duration(milliseconds: 300),
                              margin: EdgeInsets.symmetric(horizontal: 6.w),
                              width: _currentIndex == index ? 24.w : 8.w,
                              height: 8.h,
                              decoration: BoxDecoration(
                                color: _currentIndex == index
                                    ? Theme.of(context).primaryColor
                                    : AppColors.white.withValues(alpha: 0.3),
                                borderRadius: BorderRadius.circular(4.r),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                    SizedBox(height: 32.h),

                    // Action Buttons
                    if (_currentIndex < (pages.isEmpty ? 0 : pages.length - 1))
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // Skip Button
                          GestureDetector(
                            onTap: _completeOnBoarding,
                            child: Text(
                              'Skip',
                              style: AppTypography.bold14(
                                color: AppColors.white,
                              ),
                            ),
                          ),

                          // Next Button
                          ScaleTransition(
                            scale: Tween<double>(begin: 0.8, end: 1).animate(
                              CurvedAnimation(
                                parent: _slideController,
                                curve: Curves.elasticOut,
                              ),
                            ),
                            child: GestureDetector(
                              onTap: _nextPage,
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 24.w,
                                  vertical: 12.h,
                                ),
                                decoration: BoxDecoration(
                                  gradient: const LinearGradient(
                                    colors: [
                                      AppColors.kPrimaryColor,
                                      Color(0xFF0366D6),
                                    ],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                  borderRadius: BorderRadius.circular(10.r),
                                  boxShadow: [
                                    BoxShadow(
                                      color: AppColors.kPrimaryColor.withValues(
                                        alpha: 0.3,
                                      ),
                                      blurRadius: 8,
                                      offset: const Offset(0, 2),
                                    ),
                                  ],
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      'Next',
                                      style: AppTypography.bold14(
                                        color: AppColors.white,
                                      ),
                                    ),
                                    SizedBox(width: 8.w),
                                    Icon(
                                      LucideIcons.arrowRight,
                                      color: AppColors.white,
                                      size: 16.sp,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      )
                    else
                      // Get Started Button with Scale Animation
                      ScaleTransition(
                        scale: Tween<double>(begin: 0.85, end: 1).animate(
                          CurvedAnimation(
                            parent: _slideController,
                            curve: Curves.elasticOut,
                          ),
                        ),
                        child: Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [
                                AppColors.kPrimaryColor,
                                Color(0xFF0366D6),
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(12.r),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.kPrimaryColor.withValues(
                                  alpha: 0.3,
                                ),
                                blurRadius: 12,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Material(
                            color: Colors.transparent,
                            child: InkWell(
                              onTap: _completeOnBoarding,
                              borderRadius: BorderRadius.circular(12.r),
                              child: Padding(
                                padding: EdgeInsets.symmetric(vertical: 16.h),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      'Get Started',
                                      style: AppTypography.bold14(
                                        color: AppColors.white,
                                      ),
                                    ),
                                    SizedBox(width: 8.w),
                                    Icon(
                                      LucideIcons.arrowRight,
                                      color: AppColors.white,
                                      size: 18.sp,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Build individual on-boarding page with animations
  Widget _buildOnBoardingPage(dynamic pageData) {
    final page = pageData as OnBoardingEntity;
    return Stack(
      children: [
        /// Full Screen Blurred Background Image
        Positioned.fill(
          child: Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(page.assetPath),
                fit: BoxFit.cover,
              ),
            ),
            child: BackdropFilter(
              filter: ui.ImageFilter.blur(sigmaX: 3, sigmaY: 3),
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black.withValues(alpha: 0.3),
                      Colors.black.withValues(alpha: 0.5),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),

        /// Content Layer with Animations
        FadeTransition(
          opacity: Tween<double>(begin: 0, end: 1).animate(
            CurvedAnimation(parent: _fadeController, curve: Curves.easeIn),
          ),
          child: SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 40.h),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  /// Top Spacer
                  SizedBox(height: 40.h),

                  /// Text Content with Slide Animation
                  SlideTransition(
                    position:
                        Tween<Offset>(
                          begin: const Offset(0, 0.3),
                          end: Offset.zero,
                        ).animate(
                          CurvedAnimation(
                            parent: _fadeController,
                            curve: Curves.easeInSine,
                          ),
                        ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        /// Title with Bold Style
                        ScaleTransition(
                          scale: Tween<double>(begin: 0.8, end: 1).animate(
                            CurvedAnimation(
                              parent: _fadeController,
                              curve: Curves.easeOut,
                            ),
                          ),
                          child: Text(
                            page.title,
                            textAlign: TextAlign.center,
                            style: AppTypography.bold48(
                              color: AppColors.white,
                            ),
                          ),
                        ),
                        SizedBox(height: 16.h),

                        /// Description
                        Text(
                          page.description,
                          textAlign: TextAlign.center,
                          style: AppTypography.medium14(
                            color: AppColors.white.withValues(alpha: 0.85),
                          ),
                        ),
                      ],
                    ),
                  ),

                  /// Bottom Spacer
                  SizedBox(height: 40.h),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
