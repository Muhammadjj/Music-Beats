import 'package:flutter_riverpod/legacy.dart';
import 'package:jiosaavn/jiosaavn.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home_music/data/models/track_model.dart';

/// State for album songs
class AlbumSongsState {
  const AlbumSongsState({
    this.songs = const [],
    this.isLoading = false,
    this.error,
  });

  final List<HomeMusicTrackModel> songs;
  final bool isLoading;
  final String? error;

  AlbumSongsState copyWith({
    List<HomeMusicTrackModel>? songs,
    bool? isLoading,
    String? error,
  }) {
    return AlbumSongsState(
      songs: songs ?? this.songs,
      isLoading: isLoading ?? false,
      error: error,
    );
  }
}

/// Notifier to fetch and manage album songs
class AlbumSongsNotifier extends StateNotifier<AlbumSongsState> {
  AlbumSongsNotifier() : super(const AlbumSongsState());

  final _jiosaavn = JioSaavnClient();

  /// Fetch all songs from an album by album ID
  Future<void> fetchAlbumSongs(String albumId) async {
    state = state.copyWith(isLoading: true);
    try {
      // Fetch album details by ID - detailsById returns AlbumResponse with songs included
      final albumResponse = await _jiosaavn.albums.detailsById(albumId);

      // Debug: Check what we got back

      // Extract songs from album
      final songs = <HomeMusicTrackModel>[];

      // Check if songs exist in the album
      final songsList = albumResponse.songs;
      if (songsList.isEmpty) {
        state = state.copyWith(
          songs: [],
          isLoading: false,
          error: null,
        );
        return;
      }

      // Convert each song to HomeMusicTrackModel
      for (int i = 0; i < songsList.length; i++) {
        try {
          final song = songsList[i];
          final track = _songResponseToTrack(song);
          if (track != null && track.downloadUrl.isNotEmpty) {
            songs.add(track);
          } else {}
        } catch (songError) {
          // Skip songs that can't be converted
          continue;
        }
      }

      state = state.copyWith(
        songs: songs,
        isLoading: false,
        error: null,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'Failed to load album songs: ${e.toString()}',
      );
    }
  }

  /// Convert SongResponse to HomeMusicTrackModel
  HomeMusicTrackModel? _songResponseToTrack(SongResponse song) {
    try {
      // Get ID
      final id = song.id;
      if (id.isEmpty) return null;

      // Extract image URL
      var imageUrl = '';
      if (song.image != null && song.image!.isNotEmpty) {
        final image = song.image!.last;
        imageUrl = image.link;
      }

      // Extract download URL
      var mediaUrl = '';
      if (song.downloadUrl != null && song.downloadUrl!.isNotEmpty) {
        final download = song.downloadUrl!.first;
        mediaUrl = download.link;
      }

      if (mediaUrl.isEmpty) return null;

      // Get duration
      var duration = 0;
      try {
        duration = int.tryParse(song.duration) ?? 180;
      } catch (e) {
        duration = 180;
      }

      // Get title
      final title = song.name ?? 'Unknown Song';

      // Get artist
      String artist = 'Unknown Artist';
      try {
        if (song.primaryArtists.isNotEmpty) {
          // primaryArtists is a string, not a list
          artist = song.primaryArtists;
        }
      } catch (e) {
        artist = 'Unknown Artist';
      }

      // Get album name
      String album = song.album.name.isEmpty
          ? 'Unknown Album'
          : song.album.name;

      return HomeMusicTrackModel(
        id: id,
        title: title,
        artist: artist,
        album: album,
        imageUrl: imageUrl,
        duration: duration,
        songId: id,
        downloadUrl: mediaUrl,
      );
    } catch (e) {
      return null;
    }
  }
}

/// Provider for album songs
final albumSongsProvider =
    StateNotifierProvider<AlbumSongsNotifier, AlbumSongsState>(
      (ref) => AlbumSongsNotifier(),
    );
