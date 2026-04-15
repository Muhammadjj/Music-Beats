import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:music_beats/core/common/generic_list_screen.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home_music/data/models/track_model.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home_music/presentation/extensions/track_to_song_extension.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home_music/presentation/notifiers/album_songs_notifier.dart';
import 'package:music_beats/feature/music_player/presentation/providers/music_player_provider.dart';

class AlbumSongsScreen extends ConsumerStatefulWidget {
  const AlbumSongsScreen({
    required this.albumId,
    required this.albumTitle,
    this.albumImage,
    super.key,
  });

  final String albumId;
  final String albumTitle;
  final String? albumImage;

  @override
  ConsumerState<AlbumSongsScreen> createState() => _AlbumSongsScreenState();
}

class _AlbumSongsScreenState extends ConsumerState<AlbumSongsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(albumSongsProvider.notifier).fetchAlbumSongs(widget.albumId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final albumState = ref.watch(albumSongsProvider);

    return GenericListScreen<HomeMusicTrackModel>(
      title: widget.albumTitle,
      items: albumState.songs,
      isLoading: albumState.isLoading,
      error: albumState.error,
      onRetry: () =>
          ref.read(albumSongsProvider.notifier).fetchAlbumSongs(widget.albumId),
      emptyMessage: 'No songs found in this album',
      itemBuilder: (context, song) => _AlbumSongTile(song: song),
      onItemTap: (song) => _onSongTap(context, song),
    );
  }

  void _onSongTap(BuildContext context, HomeMusicTrackModel song) {
    try {
      // Check if song has valid download URL before playing
      if (song.downloadUrl.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('No download URL available for this song'),
          ),
        );
        return;
      }

      final musicPlayerNotifier = ref.read(musicPlayerProvider.notifier);
      final songModel = song.toSong();

      musicPlayerNotifier.initializeWithPlaylist([songModel], songModel);

      // Navigate to music player or show miniplayer
      // You can customize this based on your navigation setup
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error playing song: $e')),
      );
    }
  }
}

/// Individual song tile for album
class _AlbumSongTile extends StatelessWidget {
  const _AlbumSongTile({required this.song});

  final HomeMusicTrackModel song;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.r),
        color: Theme.of(context).brightness == Brightness.dark
            ? Colors.grey[900]
            : Colors.grey[200],
      ),
      child: ListTile(
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(4.r),
          child: Image.network(
            song.imageUrl,
            width: 50.w,
            height: 50.w,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                width: 50.w,
                height: 50.w,
                decoration: BoxDecoration(
                  color: Colors.grey[400],
                  borderRadius: BorderRadius.circular(4.r),
                ),
                child: const Icon(LucideIcons.music),
              );
            },
          ),
        ),
        title: Text(
          song.title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: 13.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Text(
          song.artist,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(fontSize: 11.sp, color: Colors.grey),
        ),
        trailing: Text(
          _formatDuration(song.duration),
          style: TextStyle(fontSize: 11.sp, color: Colors.grey),
        ),
      ),
    );
  }

  String _formatDuration(int seconds) {
    final minutes = seconds ~/ 60;
    final remainingSeconds = seconds % 60;
    return '$minutes:${remainingSeconds.toString().padLeft(2, '0')}';
  }
}

// Import for musicPlayerProvider
