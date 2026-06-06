// ignore_for_file: inference_failure_on_instance_creation

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:music_beats/core/network/export.dart';
import 'package:music_beats/export/export.dart';
import 'package:music_beats/feature/auth/music_sign_up/data/models/sign_up_request_model.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/profile_music/domain/profile_provider_injection.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/profile_music/presentation/notifier/profile_state.dart';
import 'package:music_beats/feature/skelton/providers/global_playlist_provider.dart';

class EditProfileScreen extends ConsumerStatefulWidget {
  const EditProfileScreen({
    required this.profile,
    super.key,
  });
  final AuthSignUpRequestModel profile;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _EditProfileScreenState();
}

class _EditProfileScreenState extends ConsumerState<EditProfileScreen> {
  late TextEditingController _nameController;
  late TextEditingController _phoneController;
  late TextEditingController _bioController;
  late TextEditingController _favoriteGenreController;
  late TextEditingController _favoriteArtistController;
  late TextEditingController _totalSongsLikedController;

  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _initializeControllers();
  }

  void _initializeControllers() {
    _nameController = TextEditingController(text: widget.profile.name);
    _phoneController = TextEditingController(text: widget.profile.phone ?? '');
    _bioController = TextEditingController(text: widget.profile.bio ?? '');
    _favoriteGenreController = TextEditingController(
      text: widget.profile.favoriteGenre ?? '',
    );
    _favoriteArtistController = TextEditingController(
      text: widget.profile.favoriteArtist ?? '',
    );
    _totalSongsLikedController = TextEditingController(
      text: widget.profile.totalSongsLiked.toString(),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _bioController.dispose();
    _favoriteGenreController.dispose();
    _favoriteArtistController.dispose();
    _totalSongsLikedController.dispose();
    super.dispose();
  }

  Future<void> _handleSave() async {
    if (_formKey.currentState!.validate()) {
      final updatedProfile = widget.profile.copyWith(
        name: _nameController.text,
        phone: _phoneController.text,
        bio: _bioController.text,
        favoriteGenre: _favoriteGenreController.text,
        favoriteArtist: _favoriteArtistController.text,
        totalSongsLiked: int.tryParse(_totalSongsLikedController.text) ?? 0,
      );

      try {
        // Update profile
        final notifier = ref.read(profileNotifierProvider.notifier);
        await notifier.updateProfile(updatedProfile);

        // Check if the update was successful
        await Future.delayed(const Duration(milliseconds: 300));

        if (!mounted) return;

        // Show success message
        CustomSnackbarWidget.showSuccessSnackbar(
          context: context,
          message: 'Profile updated successfully!',
        );

        // Navigate back
        await Future.delayed(const Duration(milliseconds: 500));

        if (mounted && context.canPop()) {
          context.pop();
        }
      } on Failure catch (e) {
        if (!mounted) return;

        CustomSnackbarWidget.showErrorSnackbar(
          context: context,
          message: 'Failed to update profile: $e',
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final profileState = ref.watch(profileNotifierProvider);
    final isLoading = profileState is ProfileUpdating;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          //! REUSABLE SLIVER APP BAR
          CustomSliverExpandableScreenAppBar(
            title: 'Edit Profile',
            onBackPressed: () => context.pop(),
          ),

          //! FORM CONTENT
          SliverToBoxAdapter(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    //! BASIC INFO SECTION
                    Text(
                      'Basic Information',
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 16.h),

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
                    SizedBox(height: 16.h),

                    // Email Field (Read-only)
                    CustomTextField(
                      controller: TextEditingController(
                        text: widget.profile.email,
                      ),
                      label: 'Email Address',
                      hint: widget.profile.email,
                      icon: LucideIcons.mail,
                      enabled: false,
                    ),
                    SizedBox(height: 16.h),

                    // Phone Field
                    CustomTextField(
                      controller: _phoneController,
                      label: 'Phone Number',
                      hint: 'Enter your phone number',
                      icon: LucideIcons.phone,
                      keyboardType: TextInputType.phone,
                      enabled: !isLoading,
                      validator: (value) {
                        if (value != null && value.isNotEmpty) {
                          if (!RegExp(r'^\d{10,}$').hasMatch(value)) {
                            return 'Please enter a valid phone number';
                          }
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 24.h),

                    //! BIO SECTION
                    Text(
                      'Bio',
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 16.h),

                    // Bio Field
                    CustomTextField(
                      controller: _bioController,
                      label: 'Bio',
                      hint: 'Tell us about yourself',
                      icon: LucideIcons.messageSquare,
                      enabled: !isLoading,
                      maxLines: 3,
                    ),
                    SizedBox(height: 24.h),

                    //! MUSIC PREFERENCES SECTION
                    Text(
                      'Music Preferences',
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 16.h),

                    // Favorite Genre Field
                    CustomTextField(
                      controller: _favoriteGenreController,
                      label: 'Favorite Genre',
                      hint: 'e.g., Pop, Rock, Jazz',
                      icon: LucideIcons.radio,
                      enabled: !isLoading,
                    ),
                    SizedBox(height: 16.h),

                    // Favorite Artist Field
                    CustomTextField(
                      controller: _favoriteArtistController,
                      label: 'Favorite Artist',
                      hint: 'e.g., The Beatles',
                      icon: LucideIcons.mic2,
                      enabled: !isLoading,
                    ),
                    SizedBox(height: 16.h),

                    // Total Liked Songs Field
                    CustomTextField(
                      controller: _totalSongsLikedController,
                      label: 'Total Songs Liked',
                      hint: '0',
                      icon: LucideIcons.heart,
                      keyboardType: TextInputType.number,
                      enabled: !isLoading,
                      validator: (value) {
                        if (value != null && value.isNotEmpty) {
                          if (int.tryParse(value) == null) {
                            return 'Please enter a valid number';
                          }
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 32.h),

                    //! ACTION BUTTONS
                    Row(
                      children: [
                        Expanded(
                          child: CustomButton(
                            height: 50.h,
                            borderRadius: 12,
                            onPressed: isLoading ? null : () => context.pop(),
                            backgroundColor: theme.colorScheme.outline
                                .withValues(
                                  alpha: 0.2,
                                ),
                            widget: Text(
                              'Cancel',
                              style: theme.textTheme.labelLarge?.copyWith(
                                color: theme.colorScheme.onSurface,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 12.w),
                        Expanded(
                          child: CustomButton(
                            height: 50.h,
                            borderRadius: 12,
                            onPressed: isLoading ? null : _handleSave,
                            backgroundColor: theme.colorScheme.primary,
                            widget: isLoading
                                ? SizedBox(
                                    height: 24.h,
                                    child: const MusicLoadingWidget(
                                      size: 20,
                                    ),
                                  )
                                : Text(
                                    'Save Changes',
                                    style: theme.textTheme.labelLarge?.copyWith(
                                      color: theme.colorScheme.onPrimary,
                                    ),
                                  ),
                          ),
                        ),
                      ],
                    ),

                    Consumer(
                      builder: (context, ref, child) {
                        final globalMusicState = ref.watch(
                          globalPlaylistProvider,
                        );
                        return SizedBox(
                          height: globalMusicState.isNotEmpty ? 70.h : 0,
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
