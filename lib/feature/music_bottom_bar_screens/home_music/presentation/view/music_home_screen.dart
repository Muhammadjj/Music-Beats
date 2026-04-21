import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:jiosaavn/jiosaavn.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:music_beats/core/network/export.dart';
import 'package:music_beats/export/export.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home_music/data/datasources/billboard_remote_data_source.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home_music/data/models/track_model.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home_music/domain/home_providers.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home_music/presentation/extensions/track_to_song_extension.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home_music/presentation/notifiers_providers/async_album_songs_provider.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home_music/presentation/providers/billboard_providers.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home_music/presentation/view/album_songs_screen.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home_music/presentation/widget/widget.dart';
import 'package:music_beats/feature/music_player/domain/music_player_provider.dart';
import 'package:music_beats/feature/skelton/providers/global_playlist_provider.dart';

class HomeScreenMusicBeats extends ConsumerStatefulWidget {
  const HomeScreenMusicBeats({super.key});

  @override
  ConsumerState<HomeScreenMusicBeats> createState() =>
      _HomeScreenMusicBeatsState();
}

class _HomeScreenMusicBeatsState extends ConsumerState<HomeScreenMusicBeats> {
  late CarouselController _carouselController;

  @override
  void initState() {
    super.initState();
    _carouselController = CarouselController();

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
    notifier.fetchAllData();
  }

  void _onPlaylistPlayTap(int index, List<HomeMusicTrackModel> tracks) {
    if (index < tracks.length) {
      final songs = tracks.map((track) => track.toSong()).toList();

      //! Update global playlist state
      ref.read(globalPlaylistProvider.notifier).setPlaylist(songs, index);

      //! Also initialize music player provider
      final musicPlayerNotifier = ref.read(musicPlayerProvider.notifier);
      musicPlayerNotifier.initializeWithPlaylist(songs, songs[index]);
    }
  }

  Future<void> _onAlbumTap(AlbumResponse album, BuildContext context) async {
    // Validate album data before navigating
    if (album.id.isEmpty || album.name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Invalid album data')),
      );
      return;
    }

    try {
      // Navigate to generic songs screen
      await Navigator.of(context).push(
        MaterialPageRoute<GenericAlbumSongsScreen<HomeMusicTrackModel>>(
          builder: (context) => GenericAlbumSongsScreen<HomeMusicTrackModel>(
            title: album.name,
            id: album.id,
            fetchProvider: asyncAlbumSongsProvider(album.id),
            songsSelector: (asyncValue) {
              return asyncValue.maybeWhen(
                data: (songs) => songs,
                orElse: () => [],
              );
            },
            imageUrl: album.image?.isNotEmpty == true
                ? album.image!.last.link
                : null,
          ),
        ),
      );
    } on Failure catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error navigating to album: $e')),
      );
    }
  }

  void _onBillboardSongTap(
    int index,
    List<BillboardChartItem> chartItems,
    BuildContext context,
  ) {
    try {
      // Convert BillboardChartItem to HomeMusicTrackModel
      final tracks = chartItems.map((item) => item.toTrackModel()).toList();

      if (index < tracks.length) {
        final songs = tracks.map((track) => track.toSong()).toList();

        // Update global playlist state
        ref.read(globalPlaylistProvider.notifier).setPlaylist(songs, index);

        // Initialize music player provider
        final musicPlayerNotifier = ref.read(musicPlayerProvider.notifier);
        musicPlayerNotifier.initializeWithPlaylist(songs, songs[index]);
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error playing song: $e')),
      );
    }
  }

  void _navigateToBillboardScreen(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<GenericAlbumSongsScreen<BillboardChartItem>>(
        builder: (context) => GenericAlbumSongsScreen<BillboardChartItem>(
          title: 'Billboard Hot 100',
          id: 'billboard_hot_100',
          fetchProvider: billboardHot100Provider,
          songsSelector: (asyncValue) {
            return asyncValue.maybeWhen(
              data: (items) => items,
              orElse: () => [],
            );
          },
          imageUrl: null,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final homeState = ref.watch(homeNotifierProvider);

    return Scaffold(
      body: CustomScrollView(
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
              // Top Charts Section
              SectionTitle(
                title: 'Top Charts',
                context: context,
              ),
              TopChartsCarouselWidget(
                homeState: homeState,
                carouselController: _carouselController,
                onCarouselTap: _onAlbumTap,
              ),

              // Daily Trending Section
              SectionTitle(
                title: 'Daily Trending',
                context: context,
              ),
              DailyTrendingWidget(
                homeState: homeState,
                onTrackTap: _onPlaylistPlayTap,
              ),
              SectionTitle(
                title: 'Billboard Hot 100',
                context: context,
              ),
              // Billboard Hot 100 Section
              BillboardHot100Widget(
                onBillboardTap: (index, items) {
                  _onBillboardSongTap(index, items, context);
                },
                onShowAllTap: () {
                  _navigateToBillboardScreen(context);
                },
              ),
              Consumer(
                builder: (context, ref, child) {
                  final global = ref.watch(globalPlaylistProvider);
                  return SizedBox(height: global.isNotEmpty ? 80.h : 10.h);
                },
              ),
            ]),
          ),
        ],
      ),
    );
  }
}
