import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:music_beats/feature/auth/music_sign_up/data/models/sign_up_request_model.dart';

class ProfileInfoCard extends StatelessWidget {
  final AuthSignUpRequestModel profile;

  const ProfileInfoCard({
    required this.profile,
    super.key,
  });

  String _formatDate(Timestamp? date) {
    if (date == null) return 'Recently';
    final dateTime = date.toDate();
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inDays == 0) {
      return 'Today';
    } else if (difference.inDays == 1) {
      return 'Yesterday';
    } else if (difference.inDays < 7) {
      return '${difference.inDays} days ago';
    } else if (difference.inDays < 30) {
      return '${(difference.inDays / 7).toStringAsFixed(0)} weeks ago';
    } else {
      final months = (difference.inDays / 30).toStringAsFixed(0);
      return 'Joined $months months ago';
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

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
        children: [
          // Email Row
          _buildInfoRow(
            theme,
            icon: LucideIcons.mail,
            label: 'Email',
            value: profile.email,
          ),
          SizedBox(height: 16.h),

          // Phone Row
          if (profile.phone != null && profile.phone!.isNotEmpty)
            Column(
              children: [
                _buildInfoRow(
                  theme,
                  icon: LucideIcons.phone,
                  label: 'Phone',
                  value: profile.phone ?? 'Not provided',
                ),
                SizedBox(height: 16.h),
              ],
            ),

          // Member Since Row
          _buildInfoRow(
            theme,
            icon: LucideIcons.calendar,
            label: 'Member Since',
            value: profile.createdAt != null
                ? _formatDate(profile.createdAt)
                : 'Recently',
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(
    ThemeData theme, {
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Icon
        Container(
          width: 40.w,
          height: 40.h,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: theme.colorScheme.primary.withValues(alpha: 0.15),
          ),
          child: Center(
            child: Icon(
              icon,
              size: 20.sp,
              color: theme.colorScheme.primary,
            ),
          ),
        ),
        SizedBox(width: 12.w),

        // Label and Value
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: theme.textTheme.labelSmall?.copyWith(
                  color: theme.textTheme.bodySmall?.color?.withValues(
                    alpha: 0.6,
                  ),
                ),
              ),
              SizedBox(height: 4.h),
              Text(
                value,
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
