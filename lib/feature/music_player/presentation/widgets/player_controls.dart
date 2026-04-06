import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lucide_icons/lucide_icons.dart';

class CustomProgressBar extends StatelessWidget {
  const CustomProgressBar({
    required this.currentPosition,
    required this.totalDuration,
    required this.onSeek,
    super.key,
  });
  final Duration currentPosition;
  final Duration totalDuration;
  final ValueChanged<Duration> onSeek;

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final hours = twoDigits(duration.inHours);
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));

    if (duration.inHours > 0) {
      return '$hours:$minutes:$seconds';
    }
    return '$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final progress = totalDuration.inMilliseconds > 0
        ? currentPosition.inMilliseconds / totalDuration.inMilliseconds
        : 0.0;

    return Column(
      children: [
        /// Progress Slider
        SliderTheme(
          data: SliderThemeData(
            trackHeight: 4.h,
            thumbShape: RoundSliderThumbShape(
              enabledThumbRadius: 6.r,
              elevation: 2,
            ),
            overlayShape: RoundSliderOverlayShape(overlayRadius: 12.r),
            activeTrackColor: theme.primaryColor,
            inactiveTrackColor: theme.primaryColor.withValues(alpha: 0.2),
            thumbColor: theme.primaryColor,
          ),
          child: Slider(
            value: progress.clamp(0, 1),
            onChanged: (value) {
              final newPosition = Duration(
                milliseconds: (value * totalDuration.inMilliseconds).toInt(),
              );
              onSeek(newPosition);
            },
          ),
        ),
        SizedBox(height: 8.h),

        /// Time Display
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                _formatDuration(currentPosition),
                style: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                  color: theme.textTheme.bodySmall?.color,
                  fontFamily: 'ReThink-Sans',
                ),
              ),
              Text(
                _formatDuration(totalDuration),
                style: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                  color: theme.textTheme.bodySmall?.color,
                  fontFamily: 'ReThink-Sans',
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class PlaybackControls extends StatelessWidget {
  const PlaybackControls({
    required this.isPlaying,
    required this.onPlayPause,
    required this.onPrevious,
    required this.onNext,
    this.canPlayPrevious = true,
    this.canPlayNext = true,
    super.key,
  });
  final bool isPlaying;
  final VoidCallback onPlayPause;
  final VoidCallback onPrevious;
  final VoidCallback onNext;
  final bool canPlayPrevious;
  final bool canPlayNext;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        /// Previous Button
        IconButton(
          icon: Icon(
            LucideIcons.skipBack,
            size: 24.sp,
          ),
          onPressed: canPlayPrevious ? onPrevious : null,
          color: canPlayPrevious ? theme.primaryColor : theme.disabledColor,
        ),
        SizedBox(width: 24.w),

        /// Play/Pause Button (Large)
        Container(
          width: 60.w,
          height: 60.w,
          decoration: BoxDecoration(
            color: theme.primaryColor,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: theme.primaryColor.withValues(alpha: 0.3),
                blurRadius: 12.r,
                spreadRadius: 2.r,
              ),
            ],
          ),
          child: IconButton(
            icon: Icon(
              isPlaying ? LucideIcons.pause : LucideIcons.play,
              size: 28.sp,
              color: Colors.white,
            ),
            onPressed: onPlayPause,
          ),
        ),
        SizedBox(width: 24.w),

        /// Next Button
        IconButton(
          icon: Icon(
            LucideIcons.skipForward,
            size: 24.sp,
          ),
          onPressed: canPlayNext ? onNext : null,
          color: canPlayNext ? theme.primaryColor : theme.disabledColor,
        ),
      ],
    );
  }
}

class SecondaryControls extends StatelessWidget {
  const SecondaryControls({
    required this.isShuffled,
    required this.repeatMode,
    required this.isFavorite,
    required this.onShufflePressed,
    required this.onRepeatPressed,
    required this.onFavoritePressed,
    required this.onLyricsPressed,
    required this.onQueuePressed,
    super.key,
  });
  final bool isShuffled;
  final String repeatMode;
  final bool isFavorite;
  final VoidCallback onShufflePressed;
  final VoidCallback onRepeatPressed;
  final VoidCallback onFavoritePressed;
  final VoidCallback onLyricsPressed;
  final VoidCallback onQueuePressed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          /// Shuffle
          _ControlButton(
            icon: LucideIcons.shuffle,
            isActive: isShuffled,
            onPressed: onShufflePressed,
            theme: theme,
          ),

          /// Lyrics
          _ControlButton(
            icon: LucideIcons.music,
            isActive: false,
            onPressed: onLyricsPressed,
            theme: theme,
          ),

          /// Favorite
          _ControlButton(
            icon: LucideIcons.heart,
            isActive: isFavorite,
            onPressed: onFavoritePressed,
            theme: theme,
            filledIcon: true,
          ),

          /// Queue
          _ControlButton(
            icon: LucideIcons.list,
            isActive: false,
            onPressed: onQueuePressed,
            theme: theme,
          ),

          /// Repeat
          _ControlButton(
            icon: repeatMode == 'one'
                ? LucideIcons.repeat1
                : LucideIcons.repeat2,
            isActive: repeatMode != 'off',
            onPressed: onRepeatPressed,
            theme: theme,
          ),
        ],
      ),
    );
  }
}

class _ControlButton extends StatelessWidget {
  const _ControlButton({
    required this.icon,
    required this.isActive,
    required this.onPressed,
    required this.theme,
    this.filledIcon = false,
  });
  final IconData icon;
  final bool isActive;
  final VoidCallback onPressed;
  final ThemeData theme;
  final bool filledIcon;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(
        filledIcon && isActive ? LucideIcons.heartOff : icon,
        size: 22.sp,
      ),
      onPressed: onPressed,
      color: isActive ? theme.primaryColor : theme.hintColor,
      padding: EdgeInsets.all(8.w),
      splashRadius: 24.r,
    );
  }
}
