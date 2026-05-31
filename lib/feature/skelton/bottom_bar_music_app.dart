// ignore_for_file: avoid_field_initializers_in_const_classes

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:miniplayer/miniplayer.dart';
import 'package:music_beats/export/export.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home_music/data/models/track_model.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home_music/presentation/extensions/track_to_song_extension.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home_music/presentation/widget/widget.dart';
import 'package:music_beats/feature/music_player/domain/music_player_provider.dart';
import 'package:music_beats/feature/skelton/providers/global_playlist_provider.dart';

/// Main Music App with Bottom Navigation Bar - Uses StatefulNavigationShell
class BottomBarMusicApp extends ConsumerStatefulWidget {
  const BottomBarMusicApp({required this.navigationShell, super.key});

  final StatefulNavigationShell navigationShell;

  @override
  ConsumerState<BottomBarMusicApp> createState() => _BottomBarMusicAppState();
}

class _BottomBarMusicAppState extends ConsumerState<BottomBarMusicApp> {
  void onPlaylistPlayTap(int index, List<HomeMusicTrackModel> tracks) {
    if (index < tracks.length) {
      final songs = tracks.map((track) => track.toSong()).toList();

      //! Update global playlist state
      ref.read(globalPlaylistProvider.notifier).setPlaylist(songs, index);

      //! Also initialize music player provider
      final musicPlayerNotifier = ref.read(musicPlayerProvider.notifier);
      musicPlayerNotifier.initializeWithPlaylist(songs, songs[index]);
    }
  }

  final List<Map<String, dynamic>> navigationItems = const [
    {
      'label': 'Home',
      'icon': LucideIcons.home,
    },
    {
      'label': 'Library',
      'icon': LucideIcons.library,
    },
    {
      'label': 'Search',
      'icon': LucideIcons.search,
    },

    {
      'label': 'Offline',
      'icon': LucideIcons.download,
    },
    {
      'label': 'Profile',
      'icon': LucideIcons.user,
    },
  ];

  void _onNavItemTapped(int index) {
    widget.navigationShell.goBranch(
      index,
      initialLocation: index == widget.navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    final playlistState = ref.watch(globalPlaylistProvider);
    final playerState = ref.watch(musicPlayerProvider);
    final currentSong = playerState.currentSong ?? playlistState.currentSong;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        final shouldClose = await AppExitDialog.showCloseDialog(context);
        if (context.mounted && shouldClose) {
          Navigator.of(context).pop();
        }
      },
      child: Scaffold(
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: widget.navigationShell.currentIndex,
          onTap: _onNavItemTapped,
          type: BottomNavigationBarType.fixed,
          items: navigationItems
              .map(
                (item) => BottomNavigationBarItem(
                  icon: Icon(item['icon'] as IconData),
                  label: item['label'] as String,
                ),
              )
              .toList(),
        ),
        body: Stack(
          children: [
            widget.navigationShell,
            if (playlistState.isNotEmpty && currentSong != null)
              Miniplayer(
                minHeight: 70.h,
                maxHeight: MediaQuery.sizeOf(context).height,
                backgroundColor: Colors.transparent,
                builder: (height, percentage) {
                  return GestureDetector(
                    onTap: () async {
                      await context.pushNamed(AppRoute.musicPlayer);
                    },
                    onVerticalDragStart: (_) async {
                      await context.pushNamed(AppRoute.musicPlayer);
                    },

                    child: CollapsedMiniPlayerWidget(
                      currentSong: currentSong,
                    ),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }
}
