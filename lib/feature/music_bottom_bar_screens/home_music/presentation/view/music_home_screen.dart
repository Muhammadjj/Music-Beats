import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:jiosaavn/jiosaavn.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:miniplayer/miniplayer.dart';
import 'package:music_beats/export/export.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home_music/data/models/track_model.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home_music/domain/home_providers.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home_music/presentation/extensions/track_to_song_extension.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home_music/presentation/view/album_songs_screen.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home_music/presentation/widget/home_widgets.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home_music/presentation/widget/widget.dart';
import 'package:music_beats/feature/music_player/domain/models/song_model.dart';
// import 'package:music_beats/feature/music_player/presentation/providers/music_player_provider.dart';
import 'package:music_beats/feature/music_player/presentation/view/music_player_screen.dart';

class HomeScreenMusicBeats extends ConsumerStatefulWidget {
  const HomeScreenMusicBeats({super.key});

  @override
  ConsumerState<HomeScreenMusicBeats> createState() =>
      _HomeScreenMusicBeatsState();
}

class _HomeScreenMusicBeatsState extends ConsumerState<HomeScreenMusicBeats> {
  late List<MusicPlayerSongModel> _playlistSongs = [];
  int _currentPlaylistSongIndex = 0;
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
      setState(() {
        _playlistSongs = songs;
        _currentPlaylistSongIndex = index;
      });

      // final musicPlayerNotifier = ref.read(musicPlayerProvider.notifier)
      //   ..initializeWithPlaylist(songs, songs[index]);
    }
  }

  void _onAlbumTap(AlbumResponse album, BuildContext context) {
    // Validate album data before navigating
    if (album.id.isEmpty || album.name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Invalid album data')),
      );
      return;
    }

    try {
      // Navigate to album songs screen
      Navigator.of(context).push(
        MaterialPageRoute<AlbumSongsScreen>(
          builder: (context) => AlbumSongsScreen(
            albumId: album.id,
            albumTitle: album.name,
            albumImage: album.image?.isNotEmpty == true
                ? album.image!.last.link
                : null,
          ),
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error navigating to album: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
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

                  SizedBox(height: 80.h),
                ]),
              ),
            ],
          ),
          // Miniplayer Widget
          if (_playlistSongs.isNotEmpty)
            Miniplayer(
              minHeight: 70.h,
              maxHeight: MediaQuery.sizeOf(context).height,
              backgroundColor: Colors.transparent,
              builder: (height, percentage) {
                if (percentage > 0.2) {
                  return const MusicPlayerScreen();
                } else {
                  return CollapsedMiniPlayerWidget(
                    currentSong: _playlistSongs[_currentPlaylistSongIndex],
                  );
                }
              },
            ),
        ],
      ),
    );
  }
}
