import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:miniplayer/miniplayer.dart';
import 'package:music_beats/core/common/common.dart';
import 'package:music_beats/export/export.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home_music/data/models/home_music_item_model.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home_music/data/models/track_model.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home_music/presentation/extensions/track_to_song_extension.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home_music/presentation/providers/home_providers.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home_music/presentation/states/home_state.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home_music/presentation/widget/widget.dart';
import 'package:music_beats/feature/music_player/domain/models/player_state_model.dart';
import 'package:music_beats/feature/music_player/domain/models/song_model.dart';
import 'package:music_beats/feature/music_player/presentation/providers/audio_service_provider.dart';
import 'package:music_beats/feature/music_player/presentation/providers/music_player_provider.dart';

class HomeScreenMusicBeats extends ConsumerStatefulWidget {
  const HomeScreenMusicBeats({super.key});

  @override
  ConsumerState<HomeScreenMusicBeats> createState() =>
      _HomeScreenMusicBeatsState();
}

class _HomeScreenMusicBeatsState extends ConsumerState<HomeScreenMusicBeats> {
  late List<Song> _playlistSongs = [];
  int _currentPlaylistSongIndex = 0;
  late CarouselController _carouselController;

  @override
  void initState() {
    super.initState();
    _carouselController = CarouselController();
    // Fetch data on widget initialization
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _initializeData();
    });
  }

  @override
  void dispose() {
    _carouselController.dispose();
    super.dispose();
  }

  void _initializeData() {
    final notifier = ref.read(homeNotifierProvider.notifier);
    // Fetch all data simultaneously
    notifier.fetchAllData();
  }

  void _onPlaylistPlayTap(int index, List<TrackModel> tracks) {
    if (index < tracks.length) {
      final songs = tracks.map((track) => track.toSong()).toList();
      setState(() {
        _playlistSongs = songs;
        _currentPlaylistSongIndex = index;
      });

      // Initialize music player
      final musicPlayerNotifier = ref.read(musicPlayerProvider.notifier);
      musicPlayerNotifier.initializeWithPlaylist(songs, songs[index]);
    }
  }

  void _onCarouselTap(int index) {
    final homeState = ref.read(homeNotifierProvider);
    final topCharts = homeState.topCharts;
    if (topCharts != null && index < topCharts.length) {
      // Convert topCharts[index] to Song
      final track = topCharts[index];
      final song = Song(
        id: track.id,
        title: track.title,
        artist: track.artist,
        album: track.album,
        albumArtUrl: track.imageUrl,
        duration: Duration(seconds: track.duration),
        songUrl: track.downloadUrl,
        dateAdded: DateTime.now(),
      );

      setState(() {
        _playlistSongs = [song];
        _currentPlaylistSongIndex = 0;
      });

      // Initialize music player
      final musicPlayerNotifier = ref.read(musicPlayerProvider.notifier);
      musicPlayerNotifier.initializeWithPlaylist([song], song);
    }
  }

  @override
  Widget build(BuildContext context) {
    // Watch single combined state notifier
    final homeState = ref.watch(homeNotifierProvider);

    return Scaffold(
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              CustomAppBar(
                title: 'Discovery',
                automaticallyImplyLeading: false,
                actions: [
                  GestureDetector(
                    onTap: () {},
                    child: const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      child: Icon(LucideIcons.search),
                    ),
                  ),
                  GestureDetector(
                    onTap: () => context.push('/settings'),
                    child: const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      child: Icon(LucideIcons.settings),
                    ),
                  ),
                ],
              ),
              SliverList(
                delegate: SliverChildListDelegate([
                  //! Featured Playlists Section
                  Padding(
                    padding: EdgeInsets.only(
                      left: 20.w,
                      top: 16.h,
                      bottom: 12.h,
                    ),
                    child: Text(
                      'Featured Playlists',
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                  ),
                  _buildPlaylistsSection(context, homeState),

                  //! Top Charts Carousel Section
                  Padding(
                    padding: EdgeInsets.only(
                      left: 20.w,
                      top: 32.h,
                      bottom: 12.h,
                    ),
                    child: Text(
                      'Top Charts',
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                  ),
                  _buildTopChartsCarousel(context, homeState),

                  //! Popular Tracks Section
                  Padding(
                    padding: EdgeInsets.only(
                      left: 20.w,
                      top: 24.h,
                      bottom: 12.h,
                    ),
                    child: Text(
                      'Popular Tracks',
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                  ),
                  _buildPopularTracksHorizontal(context, homeState),

                  //! Daily Trending Section
                  Padding(
                    padding: EdgeInsets.only(
                      left: 20.w,
                      top: 24.h,
                      bottom: 12.h,
                    ),
                    child: Text(
                      'Daily Trending',
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                  ),
                  _buildDailyTrendingHorizontal(context, homeState),

                  SizedBox(height: 80.h), // Bottom padding for miniplayer
                ]),
              ),
            ],
          ),
          // Miniplayer Widget
          if (_playlistSongs.isNotEmpty)
            Miniplayer(
              minHeight: 70.h,
              maxHeight: 450.h,
              builder: (height, percentage) {
                if (percentage > 0.2) {
                  // Full screen view
                  return _buildFullScreenPlayer(context, homeState);
                } else {
                  // Collapsed view
                  return _buildCollapsedMiniPlayer(context);
                }
              },
            ),
        ],
      ),
    );
  }

  Widget _buildPlaylistsSection(BuildContext context, HomeState homeState) {
    if (homeState.isLoadingPlaylists) {
      return SizedBox(
        height: 200.h,
        child: const Center(child: CircularProgressIndicator()),
      );
    }

    final playlists = homeState.playlists;
    if (playlists == null || playlists.isEmpty) {
      if (homeState.playlistsError != null) {
        return _buildErrorWidget(
          error: homeState.playlistsError!,
          onRetry: () {
            final notifier = ref.read(homeNotifierProvider.notifier);
            notifier.fetchTrendingPlaylists();
          },
        );
      }
      return SizedBox(
        height: 200.h,
        child: const Center(child: Text('No playlists available')),
      );
    }

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          SizedBox(width: 16.w),
          ...playlists.map(
            (playlist) => Padding(
              padding: EdgeInsets.only(right: 12.w),
              child: GestureDetector(
                onTap: () {
                  // For playlists, just show the playlist in miniplayer
                  // Playlists don't have tracks directly, so we'll create sample songs
                  final sampleSongs = [
                    Song(
                      id: playlist.id,
                      title: playlist.title,
                      artist: playlist.subtitle,
                      album: playlist.title,
                      albumArtUrl: playlist.imageUrl,
                      duration: const Duration(minutes: 3),
                      songUrl: '',
                      dateAdded: DateTime.now(),
                    ),
                  ];
                  setState(() {
                    _playlistSongs = sampleSongs;
                    _currentPlaylistSongIndex = 0;
                  });
                },
                child: Container(
                  width: 150.w,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12.r),
                    image: DecorationImage(
                      image: NetworkImage(
                        playlist.imageUrl.isEmpty
                            ? 'https://via.placeholder.com/600x800?text=${playlist.title}'
                            : playlist.imageUrl,
                      ),
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: Stack(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12.r),
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.transparent,
                              Colors.black.withValues(alpha: 0.7),
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 8.w,
                        left: 8.w,
                        right: 8.w,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              playlist.title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 11.sp,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              playlist.subtitle,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 9.sp,
                                color: Colors.grey[300],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          SizedBox(width: 16.w),
        ],
      ),
    );
  }

  Widget _buildTopChartsCarousel(BuildContext context, HomeState homeState) {
    if (homeState.isLoadingTopCharts) {
      return SizedBox(
        height: 250.h,
        child: const Center(child: CircularProgressIndicator()),
      );
    }

    final topCharts = homeState.topCharts;
    if (topCharts == null || topCharts.isEmpty) {
      if (homeState.topChartsError != null) {
        return _buildErrorWidget(
          error: homeState.topChartsError!,
          onRetry: () {
            final notifier = ref.read(homeNotifierProvider.notifier);
            notifier.fetchTopCharts();
          },
        );
      }
      return SizedBox(
        height: 250.h,
        child: const Center(child: Text('No top charts available')),
      );
    }

    // Convert TrackModel to HomeMusicItemModel
    final carouselItems = topCharts
        .map(
          (track) => HomeMusicItemModel(
            id: track.id,
            title: track.title,
            subtitle: track.artist,
            image: track.imageUrl.isEmpty
                ? 'https://via.placeholder.com/600x800?text=${track.title}'
                : track.imageUrl,
            duration: null,
            artist: track.artist,
          ),
        )
        .toList();

    return SizedBox(
      height: 250.h,
      child: CarouselView.weighted(
        controller: _carouselController,
        itemSnapping: true,
        shrinkExtent: 200.h,
        flexWeights: const [1, 5, 1],
        itemClipBehavior: Clip.none,
        onTap: _onCarouselTap,
        children: List.generate(
          carouselItems.length,
          (index) => CarouselCard(
            item: carouselItems[index],
            onTap: () {
              _onCarouselPlayTap(index, context);
            },
          ),
        ),
      ),
    );
  }

  /// Navigate to music player and play carousel songs with API data
  void _onCarouselPlayTap(int index, BuildContext context) {
    final homeState = ref.read(homeNotifierProvider);
    final topCharts = homeState.topCharts;

    // Use topCharts as the playlist (contains actual API songs with music URLs)
    if (topCharts != null && topCharts.isNotEmpty) {
      // Convert topCharts to songs
      final songs = topCharts.map((track) => track.toSong()).toList();

      // Initialize player
      setState(() {
        _playlistSongs = songs;
        _currentPlaylistSongIndex = index < songs.length ? index : 0;
      });

      final musicPlayerNotifier = ref.read(musicPlayerProvider.notifier);
      musicPlayerNotifier.initializeWithPlaylist(
        songs,
        songs[_currentPlaylistSongIndex],
      );

      // Navigate to music player
      context.push(AppRoute.musicPlayer);
    }
  }

  Widget _buildPopularTracksHorizontal(
    BuildContext context,
    HomeState homeState,
  ) {
    if (homeState.isLoadingTopCharts) {
      return Padding(
        padding: EdgeInsets.all(16.w),
        child: const CircularProgressIndicator(),
      );
    }

    final topCharts = homeState.topCharts;
    if (topCharts == null || topCharts.isEmpty) {
      return Padding(
        padding: EdgeInsets.all(16.w),
        child: const Text('No tracks available'),
      );
    }

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          SizedBox(width: 16.w),
          ...topCharts.map(
            (track) => Padding(
              padding: EdgeInsets.only(right: 12.w),
              child: GestureDetector(
                onTap: () =>
                    _onPlaylistPlayTap(topCharts.indexOf(track), topCharts),
                child: Container(
                  width: 140.w,
                  padding: EdgeInsets.all(12.w),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12.r),
                    color: Theme.of(context).brightness == Brightness.dark
                        ? Colors.grey[900]
                        : Colors.grey[200],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8.r),
                        child: Image.network(
                          track.imageUrl.isEmpty
                              ? 'https://via.placeholder.com/300x300?text=${track.title}'
                              : track.imageUrl,
                          width: 116.w,
                          height: 116.h,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              width: 116.w,
                              height: 116.h,
                              decoration: BoxDecoration(
                                color: Colors.grey[400],
                                borderRadius: BorderRadius.circular(8.r),
                              ),
                              child: const Icon(LucideIcons.music),
                            );
                          },
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        track.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 10.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        track.artist,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 8.sp,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          SizedBox(width: 16.w),
        ],
      ),
    );
  }

  Widget _buildDailyTrendingHorizontal(
    BuildContext context,
    HomeState homeState,
  ) {
    if (homeState.isLoadingDailyTrending) {
      return Padding(
        padding: EdgeInsets.all(16.w),
        child: const CircularProgressIndicator(),
      );
    }

    final dailyTrending = homeState.dailyTrending;
    if (dailyTrending == null || dailyTrending.isEmpty) {
      if (homeState.dailyTrendingError != null) {
        return _buildErrorWidget(
          error: homeState.dailyTrendingError!,
          onRetry: () {
            final notifier = ref.read(homeNotifierProvider.notifier);
            notifier.fetchDailyTrending();
          },
        );
      }
      return Padding(
        padding: EdgeInsets.all(16.w),
        child: const Text('No trending tracks available'),
      );
    }

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          SizedBox(width: 16.w),
          ...dailyTrending.map(
            (track) => Padding(
              padding: EdgeInsets.only(right: 12.w),
              child: GestureDetector(
                onTap: () => _onPlaylistPlayTap(
                  dailyTrending.indexOf(track),
                  dailyTrending,
                ),
                child: Container(
                  width: 140.w,
                  padding: EdgeInsets.all(12.w),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12.r),
                    color: Theme.of(context).brightness == Brightness.dark
                        ? Colors.grey[900]
                        : Colors.grey[200],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8.r),
                        child: Image.network(
                          track.imageUrl.isEmpty
                              ? 'https://via.placeholder.com/300x300?text=${track.title}'
                              : track.imageUrl,
                          width: 116.w,
                          height: 116.h,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              width: 116.w,
                              height: 116.h,
                              decoration: BoxDecoration(
                                color: Colors.grey[400],
                                borderRadius: BorderRadius.circular(8.r),
                              ),
                              child: const Icon(LucideIcons.music),
                            );
                          },
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        track.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 10.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        track.artist,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 8.sp,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          SizedBox(width: 16.w),
        ],
      ),
    );
  }

  Widget _buildCollapsedMiniPlayer(BuildContext context) {
    if (_playlistSongs.isEmpty ||
        _currentPlaylistSongIndex >= _playlistSongs.length) {
      return const SizedBox.shrink();
    }

    final currentSong = _playlistSongs[_currentPlaylistSongIndex];
    final playerState = ref.watch(musicPlayerProvider);
    final isPlaying = playerState.playbackState == PlaybackState.playing;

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
          Padding(
            padding: EdgeInsets.all(8.w),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8.r),
              child: Image.network(
                currentSong.albumArtUrl,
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
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  currentSong.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  currentSong.artist,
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
          IconButton(
            icon: Icon(
              isPlaying ? LucideIcons.pause : LucideIcons.play,
              size: 20.sp,
            ),
            onPressed: () async {
              if (isPlaying) {
                await ref.read(audioPlayerServiceProvider).pause();
              } else {
                await ref.read(audioPlayerServiceProvider).play();
              }
            },
          ),
        ],
      ),
    );
  }

  Widget _buildFullScreenPlayer(BuildContext context, HomeState homeState) {
    if (_playlistSongs.isEmpty ||
        _currentPlaylistSongIndex >= _playlistSongs.length) {
      return const SizedBox.shrink();
    }

    final currentSong = _playlistSongs[_currentPlaylistSongIndex];
    final playerState = ref.watch(musicPlayerProvider);
    final isPlaying = playerState.playbackState == PlaybackState.playing;

    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(16.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Now Playing',
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Album Art
                  Padding(
                    padding: EdgeInsets.all(32.w),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16.r),
                      child: Image.network(
                        currentSong.albumArtUrl,
                        width: 280.w,
                        height: 280.h,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  SizedBox(height: 32.h),
                  // Song Info
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: Column(
                      children: [
                        Text(
                          currentSong.title,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 20.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 8.h),
                        Text(
                          currentSong.artist,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 40.h),
                  // Progress Bar
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: Column(
                      children: [
                        Slider(
                          min: 0,
                          max: currentSong.duration.inSeconds.toDouble(),
                          value: playerState.currentPosition.inSeconds
                              .toDouble(),
                          onChanged: (value) async {
                            await ref
                                .read(audioPlayerServiceProvider)
                                .seek(Duration(seconds: value.toInt()));
                          },
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 8.w),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                _formatDuration(playerState.currentPosition),
                                style: TextStyle(fontSize: 12.sp),
                              ),
                              Text(
                                _formatDuration(currentSong.duration),
                                style: TextStyle(fontSize: 12.sp),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 32.h),
                        // Playback Controls
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            IconButton(
                              icon: Icon(
                                LucideIcons.skipBack,
                                size: 28.sp,
                              ),
                              onPressed: () {
                                ref
                                    .read(musicPlayerProvider.notifier)
                                    .playPrevious();
                              },
                            ),
                            Container(
                              decoration: const BoxDecoration(
                                color: Colors.blue,
                                shape: BoxShape.circle,
                              ),
                              child: IconButton(
                                icon: Icon(
                                  isPlaying
                                      ? LucideIcons.pause
                                      : LucideIcons.play,
                                  size: 28.sp,
                                  color: Colors.white,
                                ),
                                onPressed: () async {
                                  if (isPlaying) {
                                    await ref
                                        .read(audioPlayerServiceProvider)
                                        .pause();
                                  } else {
                                    await ref
                                        .read(audioPlayerServiceProvider)
                                        .play();
                                  }
                                },
                              ),
                            ),
                            IconButton(
                              icon: Icon(
                                LucideIcons.skipForward,
                                size: 28.sp,
                              ),
                              onPressed: () {
                                ref
                                    .read(musicPlayerProvider.notifier)
                                    .playNext();
                              },
                            ),
                          ],
                        ),
                        SizedBox(height: 40.h),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorWidget({
    required String error,
    required void Function() onRetry,
  }) {
    return Padding(
      padding: EdgeInsets.all(24.w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(LucideIcons.alertCircle, size: 48.sp, color: Colors.red),
          SizedBox(height: 16.h),
          Text('Error', style: Theme.of(context).textTheme.headlineSmall),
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
    );
  }

  String _formatDuration(Duration duration) {
    final minutes = duration.inMinutes;
    final seconds = duration.inSeconds % 60;
    return '$minutes:${seconds.toString().padLeft(2, '0')}';
  }
}
