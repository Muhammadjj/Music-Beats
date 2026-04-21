part of 'widget.dart';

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

    // Convert AlbumResponse to HomeMusicItemModel
    final albums = topCharts;
    final items = albums
        .map(
          (album) => MusicItemSpecialModel(
            id: album.id,
            title: album.name,
            subtitle: album.artists.isNotEmpty
                ? album.artists[0].name
                : 'Unknown',
            image: album.image?.isNotEmpty == true
                ? album.image!.last.link
                : '',
            artist: album.artists.isNotEmpty
                ? album.artists[0].name
                : 'Unknown',
          ),
        )
        .toList();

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
          items.length,
          (index) => _TopChartsCard(item: items[index]),
        ),
      ),
    );
  }
}

Widget _buildErrorWidget({
  required String error,
  required void Function() onRetry,
}) {
  return Consumer(
    builder: (context, ref, child) {
      final theme = Theme.of(context);
      return Padding(
        padding: EdgeInsets.all(24.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              LucideIcons.alertCircle,
              size: 48.sp,
              color: theme.colorScheme.error,
            ),
            SizedBox(height: 16.h),
            Text(
              'Error',
              style: theme.textTheme.titleMedium,
            ),
            SizedBox(height: 8.h),
            Text(
              error,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12.sp,
                color: theme.textTheme.bodyMedium?.color,
              ),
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
    },
  );
}

/// Top Charts Card using unified HomeMusicItemModel
class _TopChartsCard extends StatelessWidget {
  const _TopChartsCard({required this.item});

  final MusicItemSpecialModel item;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20.r),
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Album Art
          Image.network(
            item.image.isEmpty ? 'https://via.placeholder.com/300' : item.image,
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
                  item.title,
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
                  item.subtitle,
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
    final theme = Theme.of(context);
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

    // Convert tracks to HomeMusicItemModel
    final trackItems = dailyTrending
        .map((track) => MusicItemSpecialModel.fromTrackModel(track))
        .toList();

    return SizedBox(
      height: 180.h,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: trackItems.length,
          itemBuilder: (context, index) {
            final item = trackItems[index];
            return Padding(
              padding: EdgeInsets.only(right: 12.w),
              child: GestureDetector(
                onTap: () => onTrackTap(index, dailyTrending),
                child: Container(
                  width: 140.w,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12.r),
                    color: theme.cardColor,
                    border: Border.all(
                      color: theme.dividerColor.withValues(alpha: 0.1),
                      width: 1,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: theme.shadowColor.withValues(alpha: 0.05),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      // Album Art
                      ClipRRect(
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(12.r),
                          topRight: Radius.circular(12.r),
                        ),
                        child: Image.network(
                          item.image.isEmpty
                              ? 'https://via.placeholder.com/140'
                              : item.image,
                          width: double.infinity,
                          height: 100.h,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              width: double.infinity,
                              height: 100.h,
                              color: Colors.grey[400],
                              child: const Icon(LucideIcons.music),
                            );
                          },
                        ),
                      ),
                      // Song Info
                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.all(8.w),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item.title,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 11.sp,
                                      fontWeight: FontWeight.w600,
                                      color: Theme.of(
                                        context,
                                      ).textTheme.bodyLarge?.color,
                                    ),
                                  ),
                                  SizedBox(height: 4.h),
                                  Text(
                                    item.subtitle,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 9.sp,
                                      color: Theme.of(context)
                                          .textTheme
                                          .bodyMedium
                                          ?.color
                                          ?.withValues(alpha: 0.6),
                                    ),
                                  ),
                                ],
                              ),
                              Text(
                                item.duration ?? '0:00',
                                style: TextStyle(
                                  fontSize: 9.sp,
                                  color: Theme.of(context)
                                      .textTheme
                                      .bodySmall
                                      ?.color
                                      ?.withValues(alpha: 0.7),
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildErrorWidget({
    required String error,
    required void Function() onRetry,
  }) {
    return Consumer(
      builder: (context, ref, child) {
        final theme = Theme.of(context);
        return Padding(
          padding: EdgeInsets.all(24.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                LucideIcons.alertCircle,
                size: 48.sp,
                color: theme.colorScheme.error,
              ),
              SizedBox(height: 16.h),
              Text(
                'Error',
                style: theme.textTheme.titleMedium,
              ),
              SizedBox(height: 8.h),
              Text(
                error,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12.sp,
                  color: theme.textTheme.bodyMedium?.color,
                ),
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
      },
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
    final theme = Theme.of(context);
    final audioPlayer = ref.read(audioPlayerServiceProvider);
    return Container(
      // margin: EdgeInsets.only(bottom: 8.h, left: 16.w, right: 16.w),
      // padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(18.r),
        border: Border.all(
          color: theme.dividerColor.withValues(alpha: 0.35),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: theme.shadowColor.withValues(alpha: 0.22),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            theme.cardColor,
            theme.cardColor.withValues(alpha: 0.94),
          ],
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(2.w),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: theme.dividerColor.withValues(alpha: 0.45),
                width: 1,
              ),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(999.r),
              child: Image.network(
                currentSong.albumArtUrl,
                width: 48.w,
                height: 48.h,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 48.w,
                    height: 48.h,
                    decoration: BoxDecoration(
                      color: theme.dividerColor.withValues(alpha: 0.18),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      LucideIcons.music,
                      color: theme.textTheme.bodyMedium?.color,
                      size: 20.sp,
                    ),
                  );
                },
              ),
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  currentSong.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: theme.textTheme.bodyLarge?.color,
                  ),
                ),
                SizedBox(height: 3.h),
                Text(
                  currentSong.artist,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.textTheme.bodyMedium?.color?.withValues(
                      alpha: 0.72,
                    ),
                  ),
                ),
                SizedBox(height: 8.h),
                StreamBuilder<Duration>(
                  stream: audioPlayer.positionStream,
                  initialData: playerState.currentPosition,
                  builder: (context, snapshot) {
                    final currentPosition = snapshot.data ?? Duration.zero;
                    final totalDuration = playerState.totalDuration;
                    final progress = totalDuration.inMilliseconds <= 0
                        ? 0.0
                        : (currentPosition.inMilliseconds /
                                  totalDuration.inMilliseconds)
                              .clamp(0.0, 1.0);

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(999.r),
                          child: LinearProgressIndicator(
                            minHeight: 3.h,
                            value: progress,
                            backgroundColor: theme.dividerColor.withValues(
                              alpha: 0.18,
                            ),
                            valueColor: AlwaysStoppedAnimation<Color>(
                              theme.colorScheme.primary.withValues(alpha: 0.85),
                            ),
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          '${_formatDuration(currentPosition)} / ${_formatDuration(totalDuration)}',
                          style: theme.textTheme.bodySmall?.copyWith(
                            fontSize: 9.sp,
                            color: theme.textTheme.bodyMedium?.color
                                ?.withValues(
                                  alpha: 0.55,
                                ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
          SizedBox(width: 10.w),
          Container(
            width: 42.w,
            height: 42.w,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: theme.colorScheme.primary,
              boxShadow: [
                BoxShadow(
                  color: theme.colorScheme.primary.withValues(alpha: 0.28),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                customBorder: const CircleBorder(),
                onTap: () async {
                  if (isPlaying) {
                    await ref.read(audioPlayerServiceProvider).pause();
                  } else {
                    await ref.read(audioPlayerServiceProvider).play();
                  }
                },
                child: Icon(
                  isPlaying ? LucideIcons.pause : LucideIcons.play,
                  size: 20.sp,
                  color: theme.colorScheme.onPrimary,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _formatDuration(Duration duration) {
    final minutes = duration.inMinutes;
    final seconds = duration.inSeconds.remainder(60);
    return '$minutes:${seconds.toString().padLeft(2, '0')}';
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
