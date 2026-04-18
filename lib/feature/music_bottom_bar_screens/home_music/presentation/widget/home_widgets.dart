import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jiosaavn/jiosaavn.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:music_beats/core/common/widgets/music_loading_widget.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home_music/data/models/track_model.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home_music/domain/home_providers.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home_music/presentation/notifiers/home_state.dart';
import 'package:music_beats/core/service/audio_player_provider/audio_service_provider.dart';
import 'package:music_beats/feature/music_player/domain/models/music_player_song_model.dart';
import 'package:music_beats/feature/music_player/domain/models/player_state_model.dart';
import 'package:music_beats/feature/music_player/domain/music_player_provider.dart';

//! ==================== TOP CHARTS CAROUSEL (ALBUMS) ====================
class TopChartsCarouselWidget extends ConsumerWidget {
  const TopChartsCarouselWidget({
    required this.homeState,
    required this.carouselController,
    required this.onCarouselTap,
    super.key,
  });

  final HomeState homeState;
  final CarouselController carouselController;
  final void Function(AlbumResponse album, BuildContext context) onCarouselTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (homeState.isLoadingTopCharts) {
      return SizedBox(
        height: 250.h,
        child: const CenterMusicLoading(size: 45),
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
        child: const Center(child: Text('No albums available')),
      );
    }

    // topCharts is now List<AlbumResponse>
    final albums = topCharts;

    return SizedBox(
      height: 250.h,
      child: CarouselView.weighted(
        controller: carouselController,
        itemSnapping: true,
        shrinkExtent: 200.h,
        flexWeights: const [1, 5, 1],
        itemClipBehavior: Clip.none,
        onTap: (index) => onCarouselTap(albums[index], context),
        children: List.generate(
          albums.length,
          (index) => _AlbumCarouselCard(album: albums[index]),
        ),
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
          const Text('Error'),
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
}

// Album Carousel Card
class _AlbumCarouselCard extends StatelessWidget {
  const _AlbumCarouselCard({required this.album});

  final AlbumResponse album;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.hardEdge,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Album Art
          Image.network(
            album.image?.isNotEmpty == true ? album.image!.last.link : '',
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                color: Colors.grey[400],
                child: const Icon(LucideIcons.music),
              );
            },
          ),
          // Gradient overlay
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                colors: [
                  Colors.black.withValues(alpha: 0.7),
                  Colors.transparent,
                ],
              ),
            ),
          ),
          // Album Info
          Positioned(
            bottom: 16.w,
            left: 16.w,
            right: 16.w,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  album.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  album.artists.isNotEmpty
                      ? album.artists[0].name
                      : 'Unknown Artist',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 11.sp,
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ==================== DAILY TRENDING HORIZONTAL ====================
class DailyTrendingWidget extends ConsumerWidget {
  const DailyTrendingWidget({
    required this.homeState,
    required this.onTrackTap,
    super.key,
  });

  final HomeState homeState;
  final void Function(int, List<HomeMusicTrackModel>) onTrackTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (homeState.isLoadingDailyTrending) {
      return Padding(
        padding: EdgeInsets.all(16.w),
        child: const CenterMusicLoading(size: 40),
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
            (track) => _TrackCard(
              track: track,
              onTap: () =>
                  onTrackTap(dailyTrending.indexOf(track), dailyTrending),
            ),
          ),
          SizedBox(width: 16.w),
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
          const Text('Error'),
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
}

//! ==================== REUSABLE TRACK CARD ====================
class _TrackCard extends StatelessWidget {
  const _TrackCard({
    required this.track,
    required this.onTap,
  });

  final HomeMusicTrackModel track;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(right: 12.w),
      child: GestureDetector(
        onTap: onTap,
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
                  track.imageUrl,
                  width: 116.w,
                  height: 116.w,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      width: 116.w,
                      height: 116.w,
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
                  fontSize: 11.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 4.h),
              Text(
                track.artist,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 9.sp,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

//! ==================== COLLAPSED MINIPLAYER ====================
class CollapsedMiniPlayerWidget extends ConsumerWidget {
  const CollapsedMiniPlayerWidget({
    required this.currentSong,
    super.key,
  });

  final MusicPlayerSongModel currentSong;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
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
}

//! ==================== SECTION TITLE ====================
class SectionTitle extends StatelessWidget {
  const SectionTitle({
    required this.title,
    required this.context,
    super.key,
  });

  final String title;
  final BuildContext context;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 20.w,
        top: 24.h,
        bottom: 12.h,
      ),
      child: Text(
        title,
        style: Theme.of(context).textTheme.headlineMedium,
      ),
    );
  }
}
