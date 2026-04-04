import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:music_beats/feature/auth/music_sign_up/data/models/sign_up_request_model.dart';

/// Beautiful profile header with user avatar and info
class ProfileHeaderCard extends StatelessWidget {
  final SignUpRequestModel profile;
  final VoidCallback? onEditTap;

  const ProfileHeaderCard({
    required this.profile,
    this.onEditTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            theme.colorScheme.primary.withOpacity(0.15),
            theme.colorScheme.secondary.withOpacity(0.1),
          ],
        ),
        borderRadius: BorderRadius.circular(20.r),
      ),
      padding: EdgeInsets.all(24.w),
      child: Column(
        children: [
          // Avatar
          Container(
            width: 100.w,
            height: 100.h,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  theme.colorScheme.primary,
                  theme.colorScheme.secondary,
                ],
              ),
              border: Border.all(
                color: theme.colorScheme.primary.withOpacity(0.3),
                width: 3.w,
              ),
            ),
            child: profile.imageUrl != null && profile.imageUrl!.isNotEmpty
                ? ClipOval(
                    child: Image.network(
                      profile.imageUrl!,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Center(
                          child: Icon(
                            LucideIcons.user,
                            size: 48.sp,
                            color: theme.colorScheme.onPrimary,
                          ),
                        );
                      },
                    ),
                  )
                : Center(
                    child: Icon(
                      LucideIcons.user,
                      size: 48.sp,
                      color: theme.colorScheme.onPrimary,
                    ),
                  ),
          ),
          SizedBox(height: 16.h),

          // Name
          Text(
            profile.name,
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 8.h),

          // Email
          Text(
            profile.email,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.textTheme.bodySmall?.color?.withOpacity(0.7),
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 20.h),

          // Edit Button
          GestureDetector(
            onTap: onEditTap,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    theme.colorScheme.primary,
                    theme.colorScheme.primary.withOpacity(0.8),
                  ],
                ),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    LucideIcons.edit,
                    size: 18.sp,
                    color: theme.colorScheme.onPrimary,
                  ),
                  SizedBox(width: 8.w),
                  Text(
                    'Edit Profile',
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: theme.colorScheme.onPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
