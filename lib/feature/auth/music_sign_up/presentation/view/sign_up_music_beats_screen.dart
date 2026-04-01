import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:music_beats/export/export.dart';
import 'package:music_beats/feature/auth/music_sign_up/domain/sign_up_provider_injection.dart';
import 'package:music_beats/feature/auth/music_sign_up/presentation/notifier/sign_up_notifier.dart';

class SignUpScreenMusicBeats extends ConsumerStatefulWidget {
  const SignUpScreenMusicBeats({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _SignUpScreenMusicBeatsState();
}

class _SignUpScreenMusicBeatsState
    extends ConsumerState<SignUpScreenMusicBeats> {
  late TextEditingController _nameController;
  late TextEditingController _emailController;
  late TextEditingController _phoneController;
  late TextEditingController _passwordController;
  late TextEditingController _confirmPasswordController;

  late ValueNotifier<bool> _passwordVisibility;
  late ValueNotifier<bool> _confirmPasswordVisibility;

  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    _emailController = TextEditingController();
    _phoneController = TextEditingController();
    _passwordController = TextEditingController();
    _confirmPasswordController = TextEditingController();
    _passwordVisibility = ValueNotifier<bool>(false);
    _confirmPasswordVisibility = ValueNotifier<bool>(false);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _passwordVisibility.dispose();
    _confirmPasswordVisibility.dispose();
    super.dispose();
  }

  bool _isValidEmail(String email) {
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    return emailRegex.hasMatch(email);
  }

  bool _isValidPhone(String phone) {
    final phoneRegex = RegExp(r'^\d{10,}$');
    return phoneRegex.hasMatch(phone);
  }

  Future<void> _handleSignUp(WidgetRef ref) async {
    if (_formKey.currentState!.validate()) {
      // Call the sign up use case
      final notifier = ref.read(signUpNotifierProvider.notifier);
      await notifier.signUp(
        name: _nameController.text,
        email: _emailController.text,
        password: _passwordController.text,
        phone: _phoneController.text.isEmpty ? null : _phoneController.text,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final signUpState = ref.watch(signUpNotifierProvider);
    final isLoading = signUpState is SignUpLoading;

    //! Watch the sign up state
    ref.listen(signUpNotifierProvider, (previous, next) {
      if (next is SignUpSuccess) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Sign Up Successful!'),
            backgroundColor: theme.primaryColor,
            duration: const Duration(seconds: 2),
          ),
        );
        //* Navigate to home screen on successful sign up
        context.pushReplacementNamed(AppRoute.bottomBar);
      } else if (next is SignUpError) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(next.message),
            backgroundColor: theme.colorScheme.error,
            duration: const Duration(seconds: 2),
          ),
        );
      }
    });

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
                // SizedBox(height: 5.h),
                Text(
                  'Create Account',
                  style: AppTypography.bold48(
                    color: Theme.of(context).textTheme.bodyMedium?.color,
                  ),
                ),
                // SizedBox(height: 8.h),
                Text(
                  'Join Music Beats and discover amazing music',
                  style: AppTypography.medium14(
                    color: Theme.of(
                      context,
                    ).textTheme.bodyMedium?.color?.withValues(alpha: 0.7),
                  ),
                ),
                SizedBox(height: 40.h),

                // Form
                Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      // Name Field
                      CustomTextField(
                        controller: _nameController,
                        label: 'Full Name',
                        hint: 'Enter your full name',
                        icon: LucideIcons.user,
                        enabled: !isLoading,
                        validator: (value) {
                          if (value?.isEmpty ?? true) {
                            return 'Please enter your name';
                          }
                          if (value!.length < 2) {
                            return 'Name must be at least 2 characters';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 20.h),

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

                      SizedBox(height: 20.h),

                      // Phone Field (Optional)
                      CustomTextField(
                        controller: _phoneController,
                        label: 'Phone Number (Optional)',
                        hint: 'Enter your phone number',
                        icon: LucideIcons.phone,
                        keyboardType: TextInputType.phone,
                        enabled: !isLoading,
                        validator: (value) {
                          if (value != null && value.isNotEmpty) {
                            if (!_isValidPhone(value)) {
                              return 'Please enter a valid phone number';
                            }
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 20.h),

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
                            return 'Please enter a password';
                          }
                          if (value!.length < 6) {
                            return 'Password must be at least 6 characters';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 20.h),

                      // Confirm Password Field
                      CustomTextField(
                        controller: _confirmPasswordController,
                        label: 'Confirm Password',
                        hint: 'Confirm your password',
                        icon: LucideIcons.lock,
                        isPasswordField: true,
                        visibilityNotifier: _confirmPasswordVisibility,
                        enabled: !isLoading,
                        validator: (value) {
                          if (value?.isEmpty ?? true) {
                            return 'Please confirm your password';
                          }
                          if (value != _passwordController.text) {
                            return 'Passwords do not match';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 40.h),

                      // Sign Up Button
                      _buildSignUpButton(isLoading, ref, theme),
                      SizedBox(height: 24.h),

                      // Login Link
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Already have an account? ',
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
                                    context.pushReplacementNamed(
                                      AppRoute.login,
                                    );
                                  },
                            child: Text(
                              'Login',
                              style: AppTypography.bold14(
                                color: Theme.of(context).primaryColor,
                              ),
                            ),
                          ),
                        ],
                      ),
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

  Widget _buildSignUpButton(
    bool isLoading,
    WidgetRef ref,
    ThemeData themeData,
  ) {
    return CustomButton(
      height: 50.h,
      borderRadius: 10,
      allPadding: 0,
      width: double.infinity,
      padding: EdgeInsets.zero,
      onPressed: isLoading ? null : () => _handleSignUp(ref),
      backgroundColor: themeData.colorScheme.primary,
      widget: Material(
        color: Colors.transparent,
        type: MaterialType.card,
        textStyle: AppTypography.bold14(
          color: themeData.colorScheme.onPrimary,
        ),
        child: isLoading
            ? SizedBox(
                height: 24.h,
                child: CircularProgressIndicator.adaptive(
                  valueColor: AlwaysStoppedAnimation<Color>(
                    themeData.colorScheme.primary,
                  ),
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    LucideIcons.userPlus,
                    color: themeData.colorScheme.onPrimary,
                    size: 20.sp,
                  ),
                  SizedBox(width: 8.w),
                  Text(
                    'Create Account',
                    style: AppTypography.bold14(
                      color: themeData.colorScheme.onPrimary,
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
