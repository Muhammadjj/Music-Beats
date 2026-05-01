import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';

import 'package:music_beats/export/export.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/library_music/domain/entities/favorite_song_entity.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/library_music/presentation/providers/library_providers.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/library_music/presentation/providers/library_state.dart';
import 'package:music_beats/feature/music_player/domain/models/music_player_song_model.dart';
import 'package:music_beats/feature/music_player/domain/music_player_provider.dart';
import 'package:music_beats/feature/skelton/providers/global_playlist_provider.dart';

class LibraryMusicBeatsScreen extends ConsumerStatefulWidget {
  const LibraryMusicBeatsScreen({super.key});

  @override
  ConsumerState<LibraryMusicBeatsScreen> createState() =>
      _LibraryMusicBeatsScreenState();
}

class _LibraryMusicBeatsScreenState
    extends ConsumerState<LibraryMusicBeatsScreen> {
  @override
  void initState() {
    super.initState();
    // Fetch favorites when screen loads
    Future.microtask(() {
      ref.read(libraryProvider.notifier).fetchFavorites();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final libraryState = ref.watch(libraryProvider);
    final selectedTab = ref.watch(selectedTabIndexProvider);

    return CustomScrollView(
      slivers: [
        CustomAppBar(
          title: 'Library',
          automaticallyImplyLeading: false,
          actions: [
            Padding(
              padding: EdgeInsets.only(right: 16.w),
              child: GestureDetector(
                onTap: () {},
                child: Icon(
                  LucideIcons.search,
                  size: 24.sp,
                  color: theme.iconTheme.color,
                ),
              ),
            ),
          ],
        ),

        // ====================== TABS SECTION ======================
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
            child: Row(
              children: [
                Expanded(
                  child: _buildTabButton(
                    context: context,
                    label: 'Favorites',
                    isActive: selectedTab == 0,
                    onTap: () {
                      ref.read(libraryProvider.notifier).changeTab(0);
                    },
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: _buildTabButton(
                    context: context,
                    label: 'Playlists',
                    isActive: selectedTab == 1,
                    onTap: () {
                      ref.read(libraryProvider.notifier).changeTab(1);
                    },
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: _buildTabButton(
                    context: context,
                    label: 'Offline',
                    isActive: selectedTab == 2,
                    onTap: () {
                      ref.read(libraryProvider.notifier).changeTab(2);
                    },
                  ),
                ),
              ],
            ),
          ),
        ),

        // ====================== TAB CONTENT ======================
        if (selectedTab == 0) _buildFavoritesTab(libraryState, theme),
        if (selectedTab == 1) _buildPlaylistsTab(theme),
        if (selectedTab == 2) _buildOfflineTab(theme),

        // ====================== BOTTOM SPACING ======================
        Consumer(
          builder: (context, myType, child) {
            final globalBottomMiniPlayer = ref.watch(
              globalPlaylistProvider,
            );
            return SliverToBoxAdapter(
              child: SizedBox(
                height: globalBottomMiniPlayer.isNotEmpty ? 60.h : 5.h,
              ),
            );
          },
        ),
      ],
    );
  }

  /// Build Favorites Tab - shows all favorited songs
  Widget _buildFavoritesTab(LibraryState state, ThemeData theme) {
    if (state.isLoading) {
      return SliverFillRemaining(
        child: Center(
          child: CircularProgressIndicator(
            color: theme.primaryColor,
          ),
        ),
      );
    }

    if (state.favorites.isEmpty) {
      return SliverFillRemaining(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                LucideIcons.heart,
                size: 60.sp,
                color: Colors.grey.withValues(alpha: 0.5),
              ),
              SizedBox(height: 16.h),
              Text(
                'No favorites yet',
                style: theme.textTheme.titleMedium?.copyWith(
                  color: Colors.grey,
                ),
              ),
              SizedBox(height: 8.h),
              Text(
                'Add songs to favorites to see them here',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: Colors.grey.withValues(alpha: 0.7),
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      );
    }

    return SliverPadding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      sliver: SliverList(
        delegate: SliverChildBuilderDelegate(
          (context, index) => _buildFavoriteSongTile(
            context,
            state.favorites[index],
            theme,
          ),
          childCount: state.favorites.length,
        ),
      ),
    );
  }

  /// Build Playlists Tab
  Widget _buildPlaylistsTab(ThemeData theme) {
    return SliverFillRemaining(
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              LucideIcons.music,
              size: 60.sp,
              color: Colors.grey.withValues(alpha: 0.5),
            ),
            SizedBox(height: 16.h),
            Text(
              'Playlists coming soon',
              style: theme.textTheme.titleMedium?.copyWith(
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Build Offline/Downloaded Tab
  Widget _buildOfflineTab(ThemeData theme) {
    return SliverFillRemaining(
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              LucideIcons.download,
              size: 60.sp,
              color: Colors.grey.withValues(alpha: 0.5),
            ),
            SizedBox(height: 16.h),
            Text(
              'Downloaded songs',
              style: theme.textTheme.titleMedium?.copyWith(
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Build individual favorite song tile
  Widget _buildFavoriteSongTile(
    BuildContext context,
    FavoriteSongEntity song,
    ThemeData theme,
  ) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: GestureDetector(
        onTap: () => _playSong(song),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.r),
            color: theme.cardColor,
            border: Border.all(
              color: Colors.grey.withValues(alpha: 0.1),
              width: 1,
            ),
          ),
          child: Row(
            children: [
              // Album Art
              Container(
                width: 70.w,
                height: 70.h,
                margin: EdgeInsets.all(8.w),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8.r),
                  color: Colors.grey.withValues(alpha: 0.2),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8.r),
                  child: song.imageUrl != null && song.imageUrl!.isNotEmpty
                      ? Image.network(
                          song.imageUrl!,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Icon(
                            LucideIcons.music,
                            color: Colors.grey,
                            size: 32.sp,
                          ),
                        )
                      : Icon(
                          LucideIcons.music,
                          color: Colors.grey,
                          size: 32.sp,
                        ),
                ),
              ),

              // Song Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      song.songTitle,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      song.artistName,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: Colors.grey,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),

              // Heart & Menu Buttons
              IconButton(
                icon: Icon(
                  LucideIcons.heart,
                  color: Colors.red,
                  size: 20.sp,
                ),
                onPressed: () {
                  ref
                      .read(libraryProvider.notifier)
                      .removeFavorite(song.songId);
                },
              ),
              IconButton(
                icon: Icon(LucideIcons.moreVertical, size: 20.sp),
                onPressed: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTabButton({
    required BuildContext context,
    required String label,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    final theme = Theme.of(context);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 12.h),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: isActive ? theme.colorScheme.primary : Colors.transparent,
              width: 2,
            ),
          ),
        ),
        child: Center(
          child: Text(
            label,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
              color: isActive
                  ? theme.colorScheme.primary
                  : theme.textTheme.bodyMedium?.color?.withValues(alpha: 0.6),
            ),
          ),
        ),
      ),
    );
  }

  /// Play a favorite song
  Future<void> _playSong(FavoriteSongEntity favorite) async {
    // Convert FavoriteSongEntity to MusicPlayerSongModel
    final song = MusicPlayerSongModel(
      id: favorite.songId,
      title: favorite.songTitle,
      artist: favorite.artistName,
      album: '',
      duration: favorite.duration,
      albumArtUrl: favorite.imageUrl ?? '',
      songUrl: favorite.songUrl ?? '',
      dateAdded: favorite.addedDate,
      isFavorite: true,
    );

    // Convert to list for playlist
    final playlistSongs = [song];

    // Set global playlist
    ref.read(globalPlaylistProvider.notifier).setPlaylist(playlistSongs, 0);

    // Initialize player with first song
    await ref
        .read(musicPlayerProvider.notifier)
        .initializeWithPlaylist(playlistSongs, song);
  }
}
