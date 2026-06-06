import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:music_beats/feature/auth/music_sign_up/data/models/sign_up_request_model.dart';

class ProfileBioCard extends StatelessWidget {
  final AuthSignUpRequestModel profile;

  const ProfileBioCard({
    required this.profile,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    if (profile.bio == null || profile.bio!.isEmpty) {
      return _buildEmptyState(theme);
    }

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.r),
        color: theme.cardColor.withValues(alpha: 0.6),
        border: Border.all(
          color: theme.colorScheme.outline.withValues(alpha: 0.2),
        ),
      ),
      padding: EdgeInsets.all(16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            children: [
              Icon(
                LucideIcons.messageSquare,
                size: 20.sp,
                color: theme.colorScheme.primary,
              ),
              SizedBox(width: 8.w),
              Text(
                'Bio',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),

          // Bio Text
          Text(
            profile.bio ?? '',
            style: theme.textTheme.bodyMedium,
            maxLines: 5,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(ThemeData theme) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.r),
        color: theme.cardColor.withValues(alpha: 0.4),
        border: Border.all(
          color: theme.colorScheme.outline.withValues(alpha: 0.1),
          strokeAlign: BorderSide.strokeAlignInside,
        ),
      ),
      padding: EdgeInsets.all(20.w),
      child: Column(
        children: [
          Icon(
            LucideIcons.messageSquare,
            size: 32.sp,
            color: theme.colorScheme.outline.withValues(alpha: 0.4),
          ),
          SizedBox(height: 8.h),
          Text(
            'No bio yet',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.textTheme.bodySmall?.color?.withValues(alpha: 0.5),
            ),
          ),
        ],
      ),
    );
  }
}
