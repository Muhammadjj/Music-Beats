import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:miniplayer/miniplayer.dart';
import 'package:music_beats/feature/music_player/domain/models/song_model.dart';

/// Generic Miniplayer Widget
/// Shows a miniplayer that can expand to full screen
/// Takes a list of songs and builds the UI using a builder function
class GenericMiniplayerWidget extends ConsumerWidget {
  const GenericMiniplayerWidget({
    required this.songs,
    required this.currentSongIndex,
    required this.isPlaying,
    required this.onPlayPause,
    required this.onNext,
    required this.onPrevious,
    required this.fullScreenBuilder,
    this.minHeight = 70,
    this.maxHeight = 450,
    super.key,
  });

  final List<Song> songs;
  final int currentSongIndex;
  final bool isPlaying;
  final void Function() onPlayPause;
  final void Function() onNext;
  final void Function() onPrevious;
  final Widget Function(BuildContext context, Song song, bool isPlaying)
  fullScreenBuilder;
  final double minHeight;
  final double maxHeight;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (songs.isEmpty || currentSongIndex >= songs.length) {
      return const SizedBox.shrink();
    }

    final currentSong = songs[currentSongIndex];

    return Miniplayer(
      minHeight: minHeight.h,
      maxHeight: maxHeight.h,
      builder: (height, percentage) {
        if (percentage > 0.2) {
          // Full screen view
          return fullScreenBuilder(context, currentSong, isPlaying);
        } else {
          // Mini collapsed view
          return _buildCollapsedView(context, currentSong);
        }
      },
    );
  }

  Widget _buildCollapsedView(BuildContext context, Song song) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).brightness == Brightness.dark
            ? Colors.grey[900]
            : Colors.grey[200],
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Album Art
          Padding(
            padding: EdgeInsets.all(8.w),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8.r),
              child: Image.network(
                song.albumArtUrl,
                width: 50.w,
                height: 50.h,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 50.w,
                    height: 50.h,
                    decoration: BoxDecoration(
                      color: Colors.grey[400],
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    child: const Icon(LucideIcons.music),
                  );
                },
              ),
            ),
          ),
          // Song Info
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  song.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  song.artist,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 10.sp,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
          // Play/Pause Button
          IconButton(
            icon: Icon(
              isPlaying ? LucideIcons.pause : LucideIcons.play,
              size: 20.sp,
            ),
            onPressed: onPlayPause,
          ),
        ],
      ),
    );
  }
}
