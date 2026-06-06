import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:music_beats/core/common/common.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home_music/data/models/track_model.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home_music/presentation/extensions/track_to_song_extension.dart';
import 'package:music_beats/feature/music_player/domain/music_player_provider.dart';
import 'package:music_beats/feature/skelton/providers/global_playlist_provider.dart';

//! GENERIC ALBUM/PLAYLIST SONGS SCREEN

class GenericAlbumSongsScreen<T> extends ConsumerStatefulWidget {
  const GenericAlbumSongsScreen({
    required this.title,
    required this.id,
    required this.fetchProvider,
    required this.songsSelector,
    this.imageUrl,
    this.emptyMessage = 'No songs found',
    super.key,
  });

  final String title;
  final String id;
  final StateNotifierProvider<dynamic, AsyncValue<List<T>>> fetchProvider;
  final List<T> Function(AsyncValue<List<T>>) songsSelector;
  final String? imageUrl;
  final String emptyMessage;

  @override
  ConsumerState<GenericAlbumSongsScreen<T>> createState() =>
      _GenericSongsScreenState<T>();
}

class _GenericSongsScreenState<T>
    extends ConsumerState<GenericAlbumSongsScreen<T>> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // Fetch songs using the provided provider
      ref
          .read(widget.fetchProvider.notifier)
          .fetchSongs(
            widget.id,
          ); // Assuming your notifier has fetchSongs(String id)
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(widget.fetchProvider);
    final theme = Theme.of(context);

    if (state.isLoading) {
      return Scaffold(
        backgroundColor: theme.scaffoldBackgroundColor,
        body: const Center(child: CenterMusicLoading(size: 50)),
      );
    }

    if (state.hasError) {
      return Scaffold(
        backgroundColor: theme.scaffoldBackgroundColor,
        body: _buildErrorWidget(
          context,
          state.error.toString(),
          () => ref.read(widget.fetchProvider.notifier).fetchSongs(widget.id),
        ),
      );
    }

    final songs = widget.songsSelector(state);

    if (songs.isEmpty) {
      return Scaffold(
        backgroundColor: theme.scaffoldBackgroundColor,
        body: Center(child: Text(widget.emptyMessage)),
      );
    }

    return SafeArea(
      child: Scaffold(
        backgroundColor: theme.scaffoldBackgroundColor,
        body: CustomScrollView(
          slivers: [
            //! Album Art Hero Section
            SliverToBoxAdapter(
              child: _buildAlbumHeaderSection(theme),
            ),
            //! Songs List with Beautiful Design
            SliverPadding(
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 16.h),
              sliver: SliverList.builder(
                itemCount: songs.length,
                itemBuilder: (context, index) {
                  final song = songs[index];
                  return TweenAnimationBuilder<double>(
                    tween: Tween<double>(begin: 0, end: 1),
                    duration: Duration(milliseconds: 300 + (index * 50)),
                    curve: Curves.easeOut,
                    builder: (context, value, child) {
                      return Transform.translate(
                        offset: Offset(0, 20 * (1 - value)),
                        child: Opacity(
                          opacity: value,
                          child: child,
                        ),
                      );
                    },
                    child: GestureDetector(
                      onTap: () => _onSongTap(context, song, songs, index),
                      child: _GenericSongTile(song: song, index: index),
                    ),
                  );
                },
              ),
            ),
            //! Bottom Padding Dynamic based on Miniplayer visibility
            SliverToBoxAdapter(
              child: Consumer(
                builder: (context, ref, child) {
                  final playlistState = ref.watch(globalPlaylistProvider);
                  return SizedBox(
                    height: playlistState.isNotEmpty ? 50.h : 20.h,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _onSongTap(
    BuildContext context,
    T song,
    List<T> songs,
    int index,
  ) async {
    try {
      final musicPlayerNotifier = ref.read(musicPlayerProvider.notifier);

      if (song is HomeMusicTrackModel) {
        // Convert all songs to Song models
        final allSongs = songs
            .whereType<HomeMusicTrackModel>()
            .map((track) => track.toSong())
            .toList();

        if (allSongs.isEmpty) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('No valid songs available'),
            ),
          );
          return;
        }

        final currentSong = allSongs[index];

        if (currentSong.songUrl.isEmpty) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('No download URL available for this song'),
            ),
          );
          return;
        }

        //! Global Playlist Setup (Miniplayer ko support karega)
        ref.read(globalPlaylistProvider.notifier).setPlaylist(allSongs, index);

        //! Music Player Initialization
        await musicPlayerNotifier.initializeWithPlaylist(
          allSongs,
          currentSong,
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Unsupported song type')),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error playing song: $e')),
      );
    }
  }

  Widget _buildErrorWidget(
    BuildContext context,
    String error,
    VoidCallback onRetry,
  ) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(24.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              LucideIcons.alertCircle,
              size: 48.sp,
              color: Colors.red,
            ),
            SizedBox(height: 16.h),
            Text('Error', style: Theme.of(context).textTheme.titleMedium),
            SizedBox(height: 8.h),
            Text(
              error,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12.sp, color: Colors.grey),
            ),
            SizedBox(height: 24.h),
            ElevatedButton.icon(
              icon: Icon(LucideIcons.refreshCw),
              label: const Text('Retry'),
              onPressed: onRetry,
            ),
          ],
        ),
      ),
    );
  }

  //! Album Header Section with Image
  Widget _buildAlbumHeaderSection(ThemeData theme) {
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: 1),
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeOut,
      builder: (context, value, child) {
        return Transform.translate(
          offset: Offset(0, -30 * (1 - value)),
          child: Opacity(
            opacity: value,
            child: child,
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              theme.scaffoldBackgroundColor,
              theme.scaffoldBackgroundColor.withValues(alpha: 0.7),
            ],
          ),
        ),
        child: Column(
          children: [
            //! Back Button
            Padding(
              padding: EdgeInsets.only(
                left: 12.w,
                top: 12.h,
                right: 12.w,
                bottom: 16.h,
              ),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: _buildAnimatedButton(
                      icon: LucideIcons.arrowLeft,
                      theme: theme,
                      onTap: () => Navigator.pop(context),
                    ),
                  ),
                  const Spacer(),
                  //! Album Info Icon
                  GestureDetector(
                    onTap: () {},
                    child: _buildAnimatedButton(
                      icon: LucideIcons.moreVertical,
                      theme: theme,
                      onTap: () {},
                    ),
                  ),
                ],
              ),
            ),
            //! Album Art with Hero Animation
            if (widget.imageUrl != null && widget.imageUrl!.isNotEmpty)
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
                child: Hero(
                  tag: 'album_${widget.id}',
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20.r),
                    child: Container(
                      width: 280.w,
                      height: 280.w,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20.r),
                        boxShadow: [
                          BoxShadow(
                            color: theme.colorScheme.primary.withValues(
                              alpha: 0.4,
                            ),
                            blurRadius: 30,
                            spreadRadius: 5,
                            offset: const Offset(0, 15),
                          ),
                          BoxShadow(
                            color: theme.colorScheme.secondary.withValues(
                              alpha: 0.2,
                            ),
                            blurRadius: 15,
                            spreadRadius: 2,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: Image.network(
                        widget.imageUrl!,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [
                                  theme.colorScheme.primary.withValues(
                                    alpha: 0.8,
                                  ),
                                  theme.colorScheme.secondary.withValues(
                                    alpha: 0.6,
                                  ),
                                ],
                              ),
                            ),
                            child: Center(
                              child: Icon(
                                LucideIcons.music,
                                size: 80.sp,
                                color: Colors.white,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ),
              )
            else
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
                child: Container(
                  width: 280.w,
                  height: 280.w,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20.r),
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        theme.colorScheme.primary.withValues(alpha: 0.8),
                        theme.colorScheme.secondary.withValues(alpha: 0.6),
                      ],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: theme.colorScheme.primary.withValues(alpha: 0.4),
                        blurRadius: 30,
                        spreadRadius: 5,
                        offset: const Offset(0, 15),
                      ),
                    ],
                  ),
                  child: Center(
                    child: Icon(
                      LucideIcons.music,
                      size: 80.sp,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            //! Album Title & Info
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
              child: Column(
                children: [
                  //! Album Name
                  Text(
                    widget.title,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 22.sp,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.5,
                      fontFamily: 'Unageo',
                      color: theme.textTheme.bodyLarge?.color,
                    ),
                  ),
                  SizedBox(height: 12.h),
                  //! Song Count Badge with Animation
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 12.w,
                      vertical: 6.h,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20.r),
                      color: theme.colorScheme.primary.withValues(alpha: 0.15),
                      border: Border.all(
                        color: theme.colorScheme.primary.withValues(alpha: 0.3),
                      ),
                    ),
                    child: Text(
                      'Songs Collection',
                      style: TextStyle(
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w600,
                        color: theme.colorScheme.primary,
                        letterSpacing: 0.3,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  //! Animated Button Helper
  Widget _buildAnimatedButton({
    required IconData icon,
    required ThemeData theme,
    required VoidCallback onTap,
  }) {
    return Container(
      width: 40.w,
      height: 40.h,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: theme.colorScheme.primary.withValues(alpha: 0.15),
        border: Border.all(
          color: theme.colorScheme.primary.withValues(alpha: 0.3),
        ),
      ),
      child: Center(
        child: Icon(
          icon,
          size: 20.sp,
          color: theme.colorScheme.primary,
        ),
      ),
    );
  }
}

// ==================== GENERIC SONG TILE ====================

class _GenericSongTile<T> extends StatefulWidget {
  const _GenericSongTile({required this.song, required this.index, super.key});

  final T song;
  final int index;

  @override
  State<_GenericSongTile<T>> createState() => _GenericSongTileState<T>();
}

class _GenericSongTileState<T> extends State<_GenericSongTile<T>>
    with SingleTickerProviderStateMixin {
  late AnimationController _hoverController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _elevationAnimation;

  @override
  void initState() {
    super.initState();
    _hoverController = AnimationController(
      duration: const Duration(milliseconds: 250),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1, end: 1.03).animate(
      CurvedAnimation(parent: _hoverController, curve: Curves.easeOut),
    );
    _elevationAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _hoverController, curve: Curves.easeOut),
    );
  }

  @override
  void dispose() {
    _hoverController.dispose();
    super.dispose();
  }

  Future<void> _onHoverEnter() async {
    await _hoverController.forward();
  }

  Future<void> _onHoverExit() async {
    await _hoverController.reverse();
  }

  @override
  Widget build(BuildContext context) {
    // Agar T = HomeMusicTrackModel hai
    if (widget.song is HomeMusicTrackModel) {
      final track = widget.song as HomeMusicTrackModel;
      return _buildTrackTile(context, track);
    }

    // Agar future mein aur models add karne hain to yahan else if add kar sakte hain
    return const SizedBox.shrink(); // Fallback
  }

  Widget _buildTrackTile(BuildContext context, HomeMusicTrackModel track) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return ScaleTransition(
      scale: _scaleAnimation,
      child: MouseRegion(
        onEnter: (_) => _onHoverEnter(),
        onExit: (_) => _onHoverExit(),
        child: AnimatedBuilder(
          animation: _elevationAnimation,
          builder: (context, child) {
            return Container(
              margin: EdgeInsets.only(bottom: 10.h),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12.r),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: isDark
                      ? [
                          Colors.grey[900]!.withValues(
                            alpha: 0.8 + (_elevationAnimation.value * 0.1),
                          ),
                          Colors.grey[850]!.withValues(
                            alpha: 0.5 + (_elevationAnimation.value * 0.1),
                          ),
                        ]
                      : [
                          Colors.grey[200]!.withValues(
                            alpha: 0.6 + (_elevationAnimation.value * 0.1),
                          ),
                          Colors.grey[100]!.withValues(
                            alpha: 0.4 + (_elevationAnimation.value * 0.1),
                          ),
                        ],
                ),
                border: Border.all(
                  color: theme.colorScheme.primary.withValues(
                    alpha: 0.1 + (_elevationAnimation.value * 0.15),
                  ),
                  width: 1.5,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(
                      alpha: 0.05 + (_elevationAnimation.value * 0.15),
                    ),
                    blurRadius: 8 + (_elevationAnimation.value * 8),
                    offset: Offset(
                      0,
                      2 + (_elevationAnimation.value * 5),
                    ),
                  ),
                  if (_elevationAnimation.value > 0)
                    BoxShadow(
                      color: theme.colorScheme.primary.withValues(
                        alpha: _elevationAnimation.value * 0.1,
                      ),
                      blurRadius: 12,
                      spreadRadius: 1,
                    ),
                ],
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
                child: Row(
                  children: [
                    //! Album Art with Rotation Animation
                    Transform.rotate(
                      angle: _elevationAnimation.value * 0.05,
                      child: Container(
                        width: 55.w,
                        height: 55.w,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8.r),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(
                                alpha: 0.2 + (_elevationAnimation.value * 0.1),
                              ),
                              blurRadius: 8 + (_elevationAnimation.value * 4),
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8.r),
                          child: Image.network(
                            track.imageUrl,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                    colors: [
                                      theme.colorScheme.primary.withValues(
                                        alpha: 0.8,
                                      ),
                                      theme.colorScheme.secondary.withValues(
                                        alpha: 0.6,
                                      ),
                                    ],
                                  ),
                                ),
                                child: Center(
                                  child: Icon(
                                    LucideIcons.music,
                                    color: Colors.white,
                                    size: 24.sp,
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 12.w),
                    //! Song Info
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          //! Song Title
                          Text(
                            track.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.3,
                              color: theme.textTheme.bodyLarge?.color,
                            ),
                          ),
                          SizedBox(height: 4.h),
                          //! Artist Name
                          Text(
                            track.artist,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w500,
                              color: theme.textTheme.bodyMedium?.color
                                  ?.withValues(alpha: 0.7),
                              letterSpacing: 0.2,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 8.w),
                    //! Duration Badge
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10.w,
                        vertical: 6.h,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20.r),
                        color: theme.colorScheme.primary.withValues(
                          alpha: 0.15 + (_elevationAnimation.value * 0.1),
                        ),
                        border: Border.all(
                          color: theme.colorScheme.primary.withValues(
                            alpha: 0.3 + (_elevationAnimation.value * 0.2),
                          ),
                          width: 1,
                        ),
                        boxShadow: _elevationAnimation.value > 0.3
                            ? [
                                BoxShadow(
                                  color: theme.colorScheme.primary.withValues(
                                    alpha: 0.1,
                                  ),
                                  blurRadius: 4,
                                ),
                              ]
                            : [],
                      ),
                      child: Text(
                        _formatDuration(track.duration),
                        style: TextStyle(
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w600,
                          color: theme.colorScheme.primary,
                          letterSpacing: 0.3,
                        ),
                      ),
                    ),
                    SizedBox(width: 8.w),
                    //! Play Icon with Animation
                    Transform.scale(
                      scale: 1 + (_elevationAnimation.value * 0.15),
                      child: Icon(
                        LucideIcons.play,
                        size: 20.sp,
                        color: theme.colorScheme.primary.withValues(
                          alpha: 0.6 + (_elevationAnimation.value * 0.4),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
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
