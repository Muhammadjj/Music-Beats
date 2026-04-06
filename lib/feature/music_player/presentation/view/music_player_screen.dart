import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:music_beats/export/export.dart';
import 'package:music_beats/feature/music_player/domain/models/player_state_model.dart';
import 'package:music_beats/feature/music_player/presentation/providers/music_player_provider.dart';
import 'package:music_beats/feature/music_player/presentation/widgets/album_artwork.dart';
import 'package:music_beats/feature/music_player/presentation/widgets/player_controls.dart';
import 'package:music_beats/feature/music_player/presentation/widgets/queue_bottom_sheet.dart';

class MusicPlayerScreen extends ConsumerStatefulWidget {
  const MusicPlayerScreen({super.key});

  @override
  ConsumerState<MusicPlayerScreen> createState() => _MusicPlayerScreenState();
}

class _MusicPlayerScreenState extends ConsumerState<MusicPlayerScreen> {
  @override
  Widget build(BuildContext context) {
    final playerState = ref.watch(musicPlayerProvider);

    if (playerState.currentSong == null) {
      return const Scaffold(
        body: Center(
          child: Text('No song selected'),
        ),
      );
    }

    final song = playerState.currentSong!;
    final isPlaying = playerState.playbackState == PlaybackState.playing;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: Icon(LucideIcons.chevronDown, size: 24.sp),
          onPressed: () => context.pop(),
        ),
        actions: [
          IconButton(
            icon: Icon(LucideIcons.share2, size: 20.sp),
            onPressed: _shareCurrentSong,
          ),
          IconButton(
            icon: Icon(LucideIcons.moreVertical, size: 20.sp),
            onPressed: () => _showMoreOptions(context),
          ),
        ],
      ),
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            /// Album Artwork
            SliverPadding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 24.h),
              sliver: SliverToBoxAdapter(
                child: AlbumArtworkDisplay(
                  song: song,
                  showBackgroundBlur: true,
                ),
              ),
            ),

            /// Song Info
            SliverPadding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
              sliver: SliverToBoxAdapter(
                child: SongInfoDisplay(
                  title: song.title,
                  artist: song.artist,
                  album: song.album,
                ),
              ),
            ),

            /// Progress Bar
            SliverPadding(
              padding: EdgeInsets.symmetric(vertical: 16.h),
              sliver: SliverToBoxAdapter(
                child: CustomProgressBar(
                  currentPosition: playerState.currentPosition,
                  totalDuration: playerState.totalDuration,
                  onSeek: (position) {
                    ref.read(musicPlayerProvider.notifier).seek(position);
                  },
                ),
              ),
            ),

            /// Playback Controls
            SliverPadding(
              padding: EdgeInsets.symmetric(vertical: 20.h),
              sliver: SliverToBoxAdapter(
                child: PlaybackControls(
                  isPlaying: isPlaying,
                  onPlayPause: () {
                    final notifier = ref.read(musicPlayerProvider.notifier);
                    isPlaying ? notifier.pause() : notifier.play();
                  },
                  onPrevious: () {
                    ref.read(musicPlayerProvider.notifier).playPrevious();
                  },
                  onNext: () {
                    ref.read(musicPlayerProvider.notifier).playNext();
                  },
                  canPlayPrevious:
                      !playerState.isFirstSong ||
                      playerState.repeatMode != PlayerRepeatMode.off,
                  canPlayNext:
                      !playerState.isLastSong ||
                      playerState.repeatMode != PlayerRepeatMode.off,
                ),
              ),
            ),

            /// Secondary Controls
            SliverPadding(
              padding: EdgeInsets.symmetric(vertical: 16.h),
              sliver: SliverToBoxAdapter(
                child: SecondaryControls(
                  isShuffled: playerState.isShuffled,
                  repeatMode: playerState.repeatMode.name,
                  isFavorite: playerState.isFavorite,
                  onShufflePressed: () {
                    ref.read(musicPlayerProvider.notifier).toggleShuffle();
                  },
                  onRepeatPressed: () {
                    ref.read(musicPlayerProvider.notifier).changeRepeatMode();
                  },
                  onFavoritePressed: () {
                    ref.read(musicPlayerProvider.notifier).toggleFavorite();
                  },
                  onLyricsPressed: () {
                    ref.read(musicPlayerProvider.notifier).toggleLyrics();
                    _showLyrics();
                  },
                  onQueuePressed: () {
                    _showQueue(context);
                  },
                ),
              ),
            ),

            /// Extra Space
            SliverPadding(
              padding: EdgeInsets.only(bottom: 20.h),
            ),
          ],
        ),
      ),
    );
  }

  void _shareCurrentSong() {
    // Share functionality
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Share feature coming soon!')),
    );
  }

  void _showMoreOptions(BuildContext context) {
    final theme = Theme.of(context);

    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
          decoration: BoxDecoration(
            color: theme.scaffoldBackgroundColor,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _MoreOptionTile(
                icon: LucideIcons.volume2,
                title: 'Volume Control',
                onTap: () => Navigator.pop(context),
              ),
              _MoreOptionTile(
                icon: LucideIcons.zap,
                title: 'Equalizer',
                onTap: () => Navigator.pop(context),
              ),
              _MoreOptionTile(
                icon: LucideIcons.clock,
                title: 'Sleep Timer',
                onTap: () => Navigator.pop(context),
              ),
              _MoreOptionTile(
                icon: LucideIcons.plus,
                title: 'Add to Playlist',
                onTap: () => Navigator.pop(context),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showLyrics() {
    final theme = Theme.of(context);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.7,
          minChildSize: 0.5,
          maxChildSize: 0.95,
          builder: (context, scrollController) {
            return Container(
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                color: theme.scaffoldBackgroundColor,
                borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
              ),
              child: Column(
                children: [
                  Container(
                    width: 40.w,
                    height: 4.h,
                    margin: EdgeInsets.only(bottom: 16.h),
                    decoration: BoxDecoration(
                      color: theme.dividerColor,
                      borderRadius: BorderRadius.circular(2.r),
                    ),
                  ),
                  Text(
                    'Lyrics',
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Unageo',
                    ),
                  ),
                  SizedBox(height: 16.h),
                  Expanded(
                    child: ListView(
                      controller: scrollController,
                      children: [
                        const _LyricsLine(text: 'I fall back on into my fate'),
                        const _LyricsLine(
                          text: 'I call you when the cold cuts through',
                        ),
                        const _LyricsLine(
                          text: 'Wait for you',
                          isHighlighted: true,
                        ),
                        const _LyricsLine(text: 'Blinding lights'),
                        const _LyricsLine(
                          text:
                              'Every night and every day just blinding lights',
                        ),
                        const _LyricsLine(text: 'Just my muse'),
                        const _LyricsLine(
                          text: 'Just douse me in the gasoline',
                          isHighlighted: true,
                        ),
                        const _LyricsLine(text: 'So I can show you how to be'),
                        const _LyricsLine(text: 'Ooh, ooh, ooh, ooh'),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  void _showQueue(BuildContext context) {
    final playerState = ref.read(musicPlayerProvider);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return QueueBottomSheet(
          playlist: playerState.playlist,
          currentIndex: playerState.currentIndex,
          onSongTap: (index) {
            ref.read(musicPlayerProvider.notifier).jumpToSong(index);
            Navigator.pop(context);
          },
          onClose: () => Navigator.pop(context),
        );
      },
    );
  }
}

class _MoreOptionTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const _MoreOptionTile({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ListTile(
      leading: Icon(
        icon,
        color: theme.primaryColor,
        size: 20.sp,
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 14.sp,
          fontWeight: FontWeight.w500,
          fontFamily: 'Unageo',
        ),
      ),
      onTap: onTap,
    );
  }
}

class _LyricsLine extends StatelessWidget {
  final String text;
  final bool isHighlighted;

  const _LyricsLine({
    required this.text,
    this.isHighlighted = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: Text(
        text,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontSize: 14.sp,
          fontWeight: isHighlighted ? FontWeight.w600 : FontWeight.w400,
          fontFamily: 'ReThink-Sans',
          color: isHighlighted
              ? theme.primaryColor
              : theme.textTheme.bodyMedium?.color,
          height: 1.6,
        ),
      ),
    );
  }
}
