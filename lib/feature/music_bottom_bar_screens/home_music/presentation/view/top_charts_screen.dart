import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:music_beats/core/common/common.dart';
import 'package:music_beats/core/common/widgets/generic_music_list_item.dart';
import 'package:music_beats/export/export.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home_music/data/models/track_model.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home_music/presentation/extensions/track_to_song_extension.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home_music/presentation/providers/home_providers.dart';
import 'package:music_beats/feature/music_player/presentation/providers/music_player_provider.dart';

/// Top Charts Screen - Dedicated separate screen for viewing all top charts
class TopChartsScreen extends ConsumerStatefulWidget {
  const TopChartsScreen({super.key});

  @override
  ConsumerState<TopChartsScreen> createState() => _TopChartsScreenState();
}

class _TopChartsScreenState extends ConsumerState<TopChartsScreen> {
  @override
  void initState() {
    super.initState();
    // Fetch top charts data on screen load
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final notifier = ref.read(homeNotifierProvider.notifier);
      notifier.fetchTopCharts();
    });
  }

  void _onPlayTap(int index, List<TrackModel> tracks) {
    if (index < tracks.length) {
      // Convert tracks to songs for the music player
      final songs = tracks.map((track) => track.toSong()).toList();

      // Initialize the music player with the full playlist
      final musicPlayerNotifier = ref.read(musicPlayerProvider.notifier);
      musicPlayerNotifier.initializeWithPlaylist(songs, songs[index]);

      // Navigate to music player
      context.pushNamed(
        AppRoute.musicPlayer,
        extra: tracks[index],
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final homeState = ref.watch(homeNotifierProvider);

    return CustomScrollView(
      slivers: [
        // App Bar
        CustomAppBar(
          title: 'Top Charts',
          automaticallyImplyLeading: true,
          actions: [
            GestureDetector(
              onTap: () {
                context.pop();
              },
              child: const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Icon(LucideIcons.x),
              ),
            ),
          ],
        ),
        // Charts List
        SliverList(
          delegate: SliverChildBuilderDelegate(
            (context, index) {
              if (homeState.isLoadingTopCharts) {
                return SizedBox(
                  height: 200.h,
                  child: const Center(
                    child: CircularProgressIndicator(),
                  ),
                );
              }

              final topCharts = homeState.topCharts;

              if (topCharts == null || topCharts.isEmpty) {
                if (homeState.topChartsError != null) {
                  return _buildErrorState(
                    error: homeState.topChartsError!,
                    onRetry: () {
                      final notifier = ref.read(homeNotifierProvider.notifier);
                      notifier.fetchTopCharts();
                    },
                  );
                }
                return SizedBox(
                  height: 200.h,
                  child: const Center(
                    child: Text('No charts available'),
                  ),
                );
              }

              if (index == 0) {
                return Padding(
                  padding: EdgeInsets.only(left: 20.w, top: 16.h, bottom: 12.h),
                  child: Text(
                    'Latest Top Charts',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                );
              }

              // Adjust index for the actual track list
              final trackIndex = index - 1;
              if (trackIndex >= topCharts.length) {
                return const SizedBox.shrink();
              }

              final track = topCharts[trackIndex];
              return GenericMusicListItem(
                title: track.title,
                subtitle: track.artist,
                imageUrl: track.imageUrl.isEmpty
                    ? 'https://via.placeholder.com/600x800?text=${track.title}'
                    : track.imageUrl,
                onTap: () => _onPlayTap(trackIndex, topCharts),
                onPlayTap: () => _onPlayTap(trackIndex, topCharts),
              );
            },
            childCount: (homeState.topCharts?.length ?? 0) + 1,
          ),
        ),
      ],
    );
  }

  Widget _buildErrorState({
    required String error,
    required void Function() onRetry,
  }) {
    return Padding(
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
          Text(
            'Error loading charts',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          SizedBox(height: 8.h),
          Text(
            error,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12.sp,
              color: Colors.grey,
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
  }
}
