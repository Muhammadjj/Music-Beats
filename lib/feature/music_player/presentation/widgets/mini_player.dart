import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../providers/music_player_provider.dart';

class MiniPlayer extends ConsumerWidget {
  const MiniPlayer({
    required this.onExpand,
    this.height = 70,
    super.key,
  });
  final double height;
  final VoidCallback onExpand;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final playerState = ref.watch(musicPlayerProvider);
    final theme = Theme.of(context);

    if (playerState.currentSong == null) return const SizedBox.shrink();

    final song = playerState.currentSong!;

    return GestureDetector(
      onTap: onExpand,
      child: Container(
        height: height.h,
        color: theme.cardColor,
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
        child: Row(
          children: [
            /// Album Art
            Container(
              width: 50.w,
              height: 50.w,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8.r),
                image: DecorationImage(
                  image: NetworkImage(song.albumArtUrl),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(width: 12.w),

            /// Song Info
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    song.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Unageo',
                      color: theme.textTheme.bodyMedium?.color,
                    ),
                  ),
                  Text(
                    song.artist,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w400,
                      fontFamily: 'ReThink-Sans',
                      color: theme.textTheme.bodySmall?.color,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(width: 12.w),

            /// Play Button
            IconButton(
              icon: Icon(
                playerState.playbackState.name == 'playing'
                    ? LucideIcons.pause
                    : LucideIcons.play,
                size: 20.sp,
              ),
              onPressed: () {
                final notifier = ref.read(musicPlayerProvider.notifier);
                if (playerState.playbackState.name == 'playing') {
                  notifier.pause();
                } else {
                  notifier.play();
                }
              },
              color: theme.primaryColor,
            ),
          ],
        ),
      ),
    );
  }
}
