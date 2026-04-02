import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:music_beats/export/export.dart';
import 'package:music_beats/feature/auth/music_login/domain/login_provider.dart';
import 'package:music_beats/feature/auth/music_login/presentation/notifier/login_notifier.dart';

class LoginMusicBeatsScreen extends ConsumerStatefulWidget {
  const LoginMusicBeatsScreen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _LoginMusicBeatsScreenState();
}

class _LoginMusicBeatsScreenState extends ConsumerState<LoginMusicBeatsScreen> {
  late TextEditingController _emailController;
  late TextEditingController _passwordController;

  late ValueNotifier<bool> _passwordVisibility;

  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
    _passwordVisibility = ValueNotifier<bool>(false);
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _passwordVisibility.dispose();
    super.dispose();
  }

  bool _isValidEmail(String email) {
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    return emailRegex.hasMatch(email);
  }

  Future<void> _handleLogin(WidgetRef ref) async {
    if (_formKey.currentState!.validate()) {
      // Call the login use case
      final notifier = ref.read(loginNotifierProvider.notifier);
      await notifier.login(
        email: _emailController.text,
        password: _passwordController.text,
      );
    }
  }

  Future<void> _handleGoogleSignIn(WidgetRef ref) async {
    final notifier = ref.read(loginNotifierProvider.notifier);
    await notifier.googleSignIn();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // Watch the login state
    ref.listen(loginNotifierProvider, (previous, next) {
      if (next is LoginSuccess) {
        CustomSnackbarWidget.showSuccessSnackbar(
          context: context,
          message: 'Login Successful!',
          title: 'Welcome',
        );
        // Navigate to home screen on successful login
        context.pushReplacementNamed(AppRoute.bottomBar);
      } else if (next is LoginError) {
        CustomSnackbarWidget.showErrorSnackbar(
          context: context,
          message: next.message,
        );
      }
    });

    final loginState = ref.watch(loginNotifierProvider);
    final isLoading = loginState is LoginLoading;
    final isEmailLoading =
        loginState is LoginLoading && loginState.actionType == 'email';
    final isGoogleLoading =
        loginState is LoginLoading && loginState.actionType == 'google';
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
        child: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Text(
                  'Welcome Back',
                  style: AppTypography.bold48(
                    color: Theme.of(context).textTheme.bodyMedium?.color,
                  ),
                ),
                SizedBox(height: 12.h),
                Text(
                  'Login to your Music Beats account',
                  style: AppTypography.medium14(
                    color: Theme.of(
                      context,
                    ).textTheme.bodyMedium?.color?.withValues(alpha: 0.7),
                  ),
                ),
                SizedBox(height: 60.h),

                Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      // Email Field
                      CustomTextField(
                        controller: _emailController,
                        label: 'Email Address',
                        hint: 'Enter your email',
                        icon: LucideIcons.mail,
                        keyboardType: TextInputType.emailAddress,
                        enabled: !isLoading,
                        validator: (value) {
                          if (value?.isEmpty ?? true) {
                            return 'Please enter your email';
                          }
                          if (!_isValidEmail(value!)) {
                            return 'Please enter a valid email';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 24.h),

                      // Password Field
                      CustomTextField(
                        controller: _passwordController,
                        label: 'Password',
                        hint: 'Enter your password',
                        icon: LucideIcons.lock,
                        isPasswordField: true,
                        visibilityNotifier: _passwordVisibility,
                        enabled: !isLoading,
                        validator: (value) {
                          if (value?.isEmpty ?? true) {
                            return 'Please enter your password';
                          }
                          if (value!.length < 6) {
                            return 'Password must be at least 6 characters';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 12.h),

                      // Forgot Password Link
                      Align(
                        alignment: Alignment.centerRight,
                        child: GestureDetector(
                          onTap: isLoading ? null : () {},
                          child: Text(
                            'Forgot Password?',
                            style: AppTypography.medium12(
                              color: Theme.of(context).primaryColor,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 40.h),

                      // Login Button
                      _buildLoginButton(isEmailLoading, ref, theme),
                      SizedBox(height: 24.h),

                      // Sign Up Link
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Don't have an account? ",
                            style: AppTypography.medium14(
                              color:
                                  Theme.of(
                                    context,
                                  ).textTheme.bodyMedium?.color?.withValues(
                                    alpha: 0.7,
                                  ),
                            ),
                          ),
                          GestureDetector(
                            onTap: isLoading
                                ? null
                                : () async {
                                    await context.pushNamed(AppRoute.signUp);
                                  },
                            child: Text(
                              'Sign Up',
                              style: AppTypography.bold14(
                                color: Theme.of(context).primaryColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 40.h),

                      // Divider
                      Row(
                        children: [
                          Expanded(
                            child: Divider(
                              color:
                                  Theme.of(
                                    context,
                                  ).textTheme.bodyMedium?.color?.withValues(
                                    alpha: 0.3,
                                  ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16.w),
                            child: Text(
                              'Or continue with',
                              style: AppTypography.medium12(
                                color:
                                    Theme.of(
                                      context,
                                    ).textTheme.bodyMedium?.color?.withValues(
                                      alpha: 0.7,
                                    ),
                              ),
                            ),
                          ),
                          Expanded(
                            child: Divider(
                              color:
                                  Theme.of(
                                    context,
                                  ).textTheme.bodyMedium?.color?.withValues(
                                    alpha: 0.3,
                                  ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 24.h),

                      // Google Sign-In Button
                      _buildGoogleSignInButton(isGoogleLoading, ref, theme),
                      SizedBox(height: 20.h),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLoginButton(
    bool isEmailLoading,
    WidgetRef ref,
    ThemeData theme,
  ) {
    return CustomButton(
      width: double.infinity,
      onPressed: isEmailLoading ? null : () => _handleLogin(ref),
      height: 50.h,
      borderRadius: 10.r,
      allPadding: 0,
      padding: EdgeInsets.zero,
      backgroundColor: theme.colorScheme.primary,
      widget: Material(
        color: Colors.transparent,
        child: isEmailLoading
            ? SizedBox(
                height: 24.h,
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(
                    theme.colorScheme.onPrimary,
                  ),
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    LucideIcons.logIn,
                    color: theme.colorScheme.onPrimary,
                    size: 20.sp,
                  ),
                  SizedBox(width: 8.w),
                  Text(
                    'Login',
                    style: AppTypography.bold14(
                      color: theme.colorScheme.onPrimary,
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  Widget _buildGoogleSignInButton(
    bool isGoogleLoading,
    WidgetRef ref,
    ThemeData theme,
  ) {
    return CustomButton(
      width: double.infinity,
      onPressed: isGoogleLoading ? null : () => _handleGoogleSignIn(ref),
      height: 50.h,
      borderRadius: 10.r,
      allPadding: 0,
      padding: EdgeInsets.zero,
      backgroundColor: theme.colorScheme.surface,
      widget: Material(
        color: Colors.transparent,
        child: isGoogleLoading
            ? SizedBox(
                height: 24.h,
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(
                    theme.colorScheme.primary,
                  ),
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 20.sp,
                    height: 20.sp,
                    child: SvgPicture.asset(
                      AppImages.googleLogo,
                      colorFilter: ColorFilter.mode(
                        theme.colorScheme.primary,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Text(
                    'Sign in with Google',
                    style: AppTypography.bold14(
                      color: theme.textTheme.bodyMedium?.color,
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
