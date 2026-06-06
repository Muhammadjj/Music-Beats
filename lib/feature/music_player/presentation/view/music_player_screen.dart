import 'dart:ui' as ui;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:music_beats/core/service/audio_player_provider/audio_service_provider.dart';
import 'package:music_beats/export/export.dart';
import 'package:music_beats/feature/music_player/domain/models/music_player_song_model.dart';
import 'package:music_beats/feature/music_player/domain/models/player_state_model.dart';
import 'package:music_beats/feature/music_player/domain/music_player_provider.dart';
import 'package:music_beats/feature/music_player/presentation/widgets/widgets.dart';
import 'package:share_plus/share_plus.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/library_music/presentation/providers/library_providers.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/library_music/domain/entities/favorite_song_entity.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/library_music/presentation/providers/library_state.dart';

class MusicPlayerScreen extends ConsumerStatefulWidget {
  const MusicPlayerScreen({super.key});

  @override
  ConsumerState<MusicPlayerScreen> createState() => _MusicPlayerScreenState();
}

class _MusicPlayerScreenState extends ConsumerState<MusicPlayerScreen> {
  @override
  Widget build(BuildContext context) {
    final playerState = ref.watch(musicPlayerProvider);
    final libraryState = ref.watch(libraryProvider);

    if (playerState.currentSong == null) {
      return Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                LucideIcons.music,
                size: 60.sp,
                color: Colors.grey,
              ),
              SizedBox(height: 20.h),
              Text(
                'No songs available',
                style: TextStyle(
                  fontSize: 16.sp,
                  color: Colors.grey,
                  fontFamily: 'Unageo',
                ),
              ),
              SizedBox(height: 20.h),
              ElevatedButton(
                onPressed: () => context.pop(),
                child: const Text('Go Back'),
              ),
            ],
          ),
        ),
      );
    }

    final song = playerState.currentSong!;
    final isPlaying = playerState.playbackState == PlaybackState.playing;
    final isFavorited = _isSongFavoritedInLibrary(libraryState, song);

    return Scaffold(
      body: Stack(
        children: [
          ///! Blurred Background - Full Screen
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage(song.albumArtUrl),
                  fit: BoxFit.cover,
                ),
              ),
              child: BackdropFilter(
                filter: ui.ImageFilter.blur(sigmaX: 30, sigmaY: 30),
                child: Container(
                  color: Colors.black.withValues(alpha: 0.5),
                ),
              ),
            ),
          ),

          /// Content
          SafeArea(
            child: CustomScrollView(
              slivers: [
                CustomSliverExpandableScreenAppBar(
                  title: 'Music Player',
                  backgroundColor: Colors.transparent,
                  onBackPressed: () => context.pop(),
                  leadingIcon: Icon(LucideIcons.chevronDown, size: 24.sp),
                  actions: [
                    IconButton(
                      icon: Icon(LucideIcons.share2, size: 20.sp),
                      onPressed: () => _shareSong(song),
                    ),
                    IconButton(
                      icon: Icon(LucideIcons.moreVertical, size: 20.sp),
                      onPressed: () => _showMoreOptions(context),
                    ),
                  ],
                ),

                ///! Album Artwork
                SliverPadding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 24.h,
                  ),
                  sliver: SliverToBoxAdapter(
                    child: AlbumArtworkDisplay(
                      song: song,
                      showBackgroundBlur: false,
                    ),
                  ),
                ),

                ///! Song Info
                SliverPadding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 20.h,
                  ),
                  sliver: SliverToBoxAdapter(
                    child: SongInfoDisplay(
                      title: song.title,
                      artist: song.artist,
                      album: song.album,
                    ),
                  ),
                ),

                ///! Progress Bar
                SliverPadding(
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                  sliver: SliverToBoxAdapter(
                    child: StreamBuilder<Duration>(
                      stream: ref
                          .read(audioPlayerServiceProvider)
                          .positionStream,
                      initialData: Duration.zero,
                      builder: (context, snapshot) {
                        return CustomProgressBar(
                          currentPosition: snapshot.data ?? Duration.zero,
                          totalDuration: playerState.totalDuration,
                          onSeek: (position) async {
                            await ref
                                .read(musicPlayerProvider.notifier)
                                .seek(position);
                          },
                        );
                      },
                    ),
                  ),
                ),

                ///! Playback Controls
                SliverPadding(
                  padding: EdgeInsets.symmetric(vertical: 20.h),
                  sliver: SliverToBoxAdapter(
                    child: PlaybackControls(
                      isPlaying: isPlaying,
                      onPlayPause: () async {
                        final notifier = ref.read(musicPlayerProvider.notifier);
                        if (isPlaying) {
                          await notifier.pause();
                        } else {
                          await notifier.play();
                        }
                      },
                      onPrevious: () async {
                        await ref
                            .read(musicPlayerProvider.notifier)
                            .playPrevious();
                      },
                      onNext: () async {
                        await ref.read(musicPlayerProvider.notifier).playNext();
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

                ///! Secondary Controls
                SliverPadding(
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                  sliver: SliverToBoxAdapter(
                    child: SecondaryControls(
                      isShuffled: playerState.isShuffled,
                      repeatMode: playerState.repeatMode.name,
                      isFavorite: isFavorited,

                      onShufflePressed: () {
                        ref.read(musicPlayerProvider.notifier).toggleShuffle();
                      },
                      onRepeatPressed: () {
                        ref
                            .read(musicPlayerProvider.notifier)
                            .changeRepeatMode();
                      },
                      onFavoritePressed: () async {
                        await _syncFavoriteToLibrary(
                          ref,
                          song,
                          isFavorited,
                        );
                        ref.read(musicPlayerProvider.notifier).toggleFavorite();
                      },
                      onLyricsPressed: () async {
                        ref.read(musicPlayerProvider.notifier).toggleLyrics();
                        await _showLyrics();
                      },
                      onQueuePressed: () async {
                        await _showQueue(context);
                      },
                    ),
                  ),
                ),

                ///! Extra Space
                SliverPadding(
                  padding: EdgeInsets.only(bottom: 20.h),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  //! Share the current song
  Future<void> _shareSong(MusicPlayerSongModel song) async {
    try {
      final message =
          'Check out "${song.title}" by ${song.artist} on Music Beats! and link ${song.albumArtUrl}🎵';

      await Share.share(
        message,
        subject: 'Listen to ${song.title}',
      );
    } catch (e) {
      if (mounted) {
        CustomSnackbarWidget.showErrorSnackbar(
          context: context,
          message: 'Failed to share song',
        );
      }
    }
  }

  Future<void> _syncFavoriteToLibrary(
    WidgetRef ref,
    MusicPlayerSongModel song,
    bool wasFavorite,
  ) async {
    final libraryState = ref.read(libraryProvider);
    final songKey = _favoriteKeyForSong(song);

    final matchingFavorites = libraryState.favorites.where((fav) {
      final favKey = _favoriteKeyForFavorite(fav);
      final isSameTitleArtist =
          fav.songTitle.trim().toLowerCase() ==
              song.title.trim().toLowerCase() &&
          fav.artistName.trim().toLowerCase() ==
              song.artist.trim().toLowerCase();
      return favKey == songKey || isSameTitleArtist;
    }).toList();

    final favoriteEntity = FavoriteSongEntity(
      // Prefer URL-based stable key to avoid duplicates when source IDs vary.
      songId: songKey,
      songTitle: song.title,
      artistName: song.artist,
      imageUrl: song.albumArtUrl,
      addedDate: song.dateAdded,
      duration: song.duration,
      songUrl: song.songUrl,
    );

    if (wasFavorite) {
      for (final favorite in matchingFavorites) {
        await ref
            .read(libraryProvider.notifier)
            .removeFavorite(favorite.songId);
      }
    } else {
      await ref.read(libraryProvider.notifier).addFavorite(favoriteEntity);
    }
  }

  bool _isSongFavoritedInLibrary(
    LibraryState libraryState,
    MusicPlayerSongModel song,
  ) {
    final songKey = _favoriteKeyForSong(song);
    return libraryState.favorites.any((FavoriteSongEntity fav) {
      final favKey = _favoriteKeyForFavorite(fav);
      final isSameTitleArtist =
          fav.songTitle.trim().toLowerCase() ==
              song.title.trim().toLowerCase() &&
          fav.artistName.trim().toLowerCase() ==
              song.artist.trim().toLowerCase();
      return favKey == songKey || isSameTitleArtist;
    });
  }

  String _favoriteKeyForSong(MusicPlayerSongModel song) {
    final normalizedUrl = song.songUrl.trim().toLowerCase();
    if (normalizedUrl.isNotEmpty) {
      return 'url:$normalizedUrl';
    }
    return 'id:${song.id.trim().toLowerCase()}';
  }

  String _favoriteKeyForFavorite(FavoriteSongEntity favorite) {
    final normalizedUrl = (favorite.songUrl ?? '').trim().toLowerCase();
    if (normalizedUrl.isNotEmpty) {
      return 'url:$normalizedUrl';
    }
    return 'id:${favorite.songId.trim().toLowerCase()}';
  }

  Future<void> _showMoreOptions(BuildContext context) async {
    final theme = Theme.of(context);

    await showModalBottomSheet<void>(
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

  Future<void> _showLyrics() async {
    final theme = Theme.of(context);

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: AppColors.kTransparent,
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
                      children: const [
                        _LyricsLine(text: 'I fall back on into my fate'),
                        _LyricsLine(
                          text: 'I call you when the cold cuts through',
                        ),
                        _LyricsLine(
                          text: 'Wait for you',
                          isHighlighted: true,
                        ),
                        _LyricsLine(text: 'Blinding lights'),
                        _LyricsLine(
                          text:
                              'Every night and every day just blinding lights',
                        ),
                        _LyricsLine(text: 'Just my muse'),
                        _LyricsLine(
                          text: 'Just douse me in the gasoline',
                          isHighlighted: true,
                        ),
                        _LyricsLine(text: 'So I can show you how to be'),
                        _LyricsLine(text: 'Ooh, ooh, ooh, ooh'),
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

  Future<void> _showQueue(BuildContext context) async {
    final playerState = ref.read(musicPlayerProvider);

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: AppColors.kTransparent,
      builder: (context) {
        return QueueBottomSheet(
          playlist: playerState.playlist,
          currentIndex: playerState.currentIndex,
          onSongTap: (index) async {
            await ref.read(musicPlayerProvider.notifier).jumpToSong(index);
            if (context.mounted) Navigator.pop(context);
          },
          onClose: () => Navigator.pop(context),
        );
      },
    );
  }
}

class _MoreOptionTile extends StatelessWidget {
  const _MoreOptionTile({
    required this.icon,
    required this.title,
    required this.onTap,
  });
  final IconData icon;
  final String title;
  final VoidCallback onTap;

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
  const _LyricsLine({
    required this.text,
    this.isHighlighted = false,
  });
  final String text;
  final bool isHighlighted;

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
