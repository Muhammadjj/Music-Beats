import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:music_beats/feature/auth/music_sign_up/data/models/sign_up_request_model.dart';

class ProfileMusicPreferencesCard extends StatelessWidget {
  final AuthSignUpRequestModel profile;

  const ProfileMusicPreferencesCard({
    required this.profile,
    super.key,
  });

  bool get _hasPreferences =>
      (profile.favoriteGenre != null && profile.favoriteGenre!.isNotEmpty) ||
      (profile.favoriteArtist != null && profile.favoriteArtist!.isNotEmpty) ||
      profile.totalSongsLiked > 0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    if (!_hasPreferences) {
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
                LucideIcons.music,
                size: 20.sp,
                color: theme.colorScheme.primary,
              ),
              SizedBox(width: 8.w),
              Text(
                'Music Preferences',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          SizedBox(height: 16.h),

          // Favorite Genre
          if (profile.favoriteGenre != null &&
              profile.favoriteGenre!.isNotEmpty)
            Column(
              children: [
                _buildPreferenceRow(
                  theme,
                  icon: LucideIcons.radio,
                  label: 'Favorite Genre',
                  value: profile.favoriteGenre ?? 'Not set',
                ),
                SizedBox(height: 12.h),
              ],
            ),

          // Favorite Artist
          if (profile.favoriteArtist != null &&
              profile.favoriteArtist!.isNotEmpty)
            Column(
              children: [
                _buildPreferenceRow(
                  theme,
                  icon: LucideIcons.mic2,
                  label: 'Favorite Artist',
                  value: profile.favoriteArtist ?? 'Not set',
                ),
                SizedBox(height: 12.h),
              ],
            ),

          // Total Liked Songs
          if (profile.totalSongsLiked > 0)
            _buildPreferenceRow(
              theme,
              icon: LucideIcons.heart,
              label: 'Liked Songs',
              value: '${profile.totalSongsLiked} songs',
            ),
        ],
      ),
    );
  }

  Widget _buildPreferenceRow(
    ThemeData theme, {
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Row(
      children: [
        Icon(
          icon,
          size: 18.sp,
          color: theme.colorScheme.primary.withValues(alpha: 0.7),
        ),
        SizedBox(width: 12.w),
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
              SizedBox(height: 2.h),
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
            LucideIcons.music,
            size: 32.sp,
            color: theme.colorScheme.outline.withValues(alpha: 0.4),
          ),
          SizedBox(height: 8.h),
          Text(
            'No music preferences yet',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.textTheme.bodySmall?.color?.withValues(alpha: 0.5),
            ),
          ),
        ],
      ),
    );
  }
}
