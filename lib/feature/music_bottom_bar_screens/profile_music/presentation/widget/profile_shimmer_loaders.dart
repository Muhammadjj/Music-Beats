import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

/// Shimmer loading for Profile Header Card
class ProfileHeaderShimmer extends StatelessWidget {
  const ProfileHeaderShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Shimmer.fromColors(
      baseColor: theme.cardColor.withValues(alpha: 0.3),
      highlightColor: theme.cardColor.withValues(alpha: 0.1),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20.r),
          color: theme.cardColor,
        ),
        padding: EdgeInsets.all(24.w),
        child: Column(
          children: [
            // Avatar shimmer
            Container(
              width: 100.w,
              height: 100.h,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: theme.cardColor,
              ),
            ),
            SizedBox(height: 16.h),

            // Name shimmer
            Container(
              width: 150.w,
              height: 20.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4.r),
                color: theme.cardColor,
              ),
            ),
            SizedBox(height: 8.h),

            // Email shimmer
            Container(
              width: 120.w,
              height: 16.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4.r),
                color: theme.cardColor,
              ),
            ),
            SizedBox(height: 16.h),

            // Edit button shimmer
            Container(
              width: 80.w,
              height: 36.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8.r),
                color: theme.cardColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Shimmer loading for Profile Info Card
class ProfileInfoShimmer extends StatelessWidget {
  const ProfileInfoShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Shimmer.fromColors(
      baseColor: theme.cardColor.withValues(alpha: 0.3),
      highlightColor: theme.cardColor.withValues(alpha: 0.1),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.r),
          color: theme.cardColor,
        ),
        padding: EdgeInsets.all(16.w),
        child: Column(
          children: [
            // Email row shimmer
            _buildShimmerInfoRow(theme),
            SizedBox(height: 16.h),

            // Phone row shimmer
            _buildShimmerInfoRow(theme),
            SizedBox(height: 16.h),

            // Member since row shimmer
            _buildShimmerInfoRow(theme),
          ],
        ),
      ),
    );
  }

  Widget _buildShimmerInfoRow(ThemeData theme) {
    return Row(
      children: [
        // Icon placeholder
        Container(
          width: 20.w,
          height: 20.h,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4.r),
            color: theme.cardColor,
          ),
        ),
        SizedBox(width: 12.w),

        // Label placeholder
        Container(
          width: 50.w,
          height: 16.h,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4.r),
            color: theme.cardColor,
          ),
        ),
        const Spacer(),

        // Value placeholder
        Container(
          width: 100.w,
          height: 16.h,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4.r),
            color: theme.cardColor,
          ),
        ),
      ],
    );
  }
}

/// Shimmer loading for Profile Bio Card
class ProfileBioShimmer extends StatelessWidget {
  const ProfileBioShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Shimmer.fromColors(
      baseColor: theme.cardColor.withValues(alpha: 0.3),
      highlightColor: theme.cardColor.withValues(alpha: 0.1),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.r),
          color: theme.cardColor,
        ),
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header shimmer
            Row(
              children: [
                Container(
                  width: 20.w,
                  height: 20.h,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4.r),
                    color: theme.cardColor,
                  ),
                ),
                SizedBox(width: 8.w),
                Container(
                  width: 50.w,
                  height: 20.h,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4.r),
                    color: theme.cardColor,
                  ),
                ),
              ],
            ),
            SizedBox(height: 12.h),

            // Bio text shimmer (multiple lines)
            ...[1, 2, 3].map(
              (index) => Padding(
                padding: EdgeInsets.only(bottom: 8.h),
                child: Container(
                  width: index == 3 ? 200.w : double.infinity,
                  height: 14.h,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4.r),
                    color: theme.cardColor,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Shimmer loading for Profile Music Preferences Card
class ProfileMusicPreferencesShimmer extends StatelessWidget {
  const ProfileMusicPreferencesShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Shimmer.fromColors(
      baseColor: theme.cardColor.withValues(alpha: 0.3),
      highlightColor: theme.cardColor.withValues(alpha: 0.1),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.r),
          color: theme.cardColor,
        ),
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header shimmer
            Row(
              children: [
                Container(
                  width: 20.w,
                  height: 20.h,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4.r),
                    color: theme.cardColor,
                  ),
                ),
                SizedBox(width: 8.w),
                Container(
                  width: 120.w,
                  height: 20.h,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4.r),
                    color: theme.cardColor,
                  ),
                ),
              ],
            ),
            SizedBox(height: 16.h),

            // Genre shimmer
            _buildShimmerPreferenceRow(theme),
            SizedBox(height: 12.h),

            // Artist shimmer
            _buildShimmerPreferenceRow(theme),
            SizedBox(height: 12.h),

            // Songs liked shimmer
            _buildShimmerPreferenceRow(theme),
          ],
        ),
      ),
    );
  }

  Widget _buildShimmerPreferenceRow(ThemeData theme) {
    return Row(
      children: [
        Container(
          width: 16.w,
          height: 16.h,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: theme.cardColor,
          ),
        ),
        SizedBox(width: 12.w),
        Expanded(
          flex: 1,
          child: Container(
            height: 16.h,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4.r),
              color: theme.cardColor,
            ),
          ),
        ),
        SizedBox(width: 12.w),
        Container(
          width: 80.w,
          height: 16.h,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4.r),
            color: theme.cardColor,
          ),
        ),
      ],
    );
  }
}
