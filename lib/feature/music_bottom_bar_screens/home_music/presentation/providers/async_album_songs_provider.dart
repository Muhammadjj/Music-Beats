import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:jiosaavn/jiosaavn.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home_music/data/models/track_model.dart';

//! Async notifier for album songs that returns AsyncValue
class AsyncAlbumSongsNotifier
    extends StateNotifier<AsyncValue<List<HomeMusicTrackModel>>> {
  AsyncAlbumSongsNotifier() : super(const AsyncValue.loading());

  final _jiosaavn = JioSaavnClient();

  /// Fetch songs for a specific album
  Future<void> fetchSongs(String albumId) async {
    state = const AsyncValue.loading();
    try {
      final albumResponse = await _jiosaavn.albums.detailsById(albumId);
      final songs = <HomeMusicTrackModel>[];

      final songsList = albumResponse.songs;
      if (songsList.isEmpty) {
        state = const AsyncValue.data([]);
        return;
      }

      // Convert each song to HomeMusicTrackModel
      for (var i = 0; i < songsList.length; i++) {
        try {
          final song = songsList[i];
          final track = _songResponseToTrack(song);
          if (track != null && track.downloadUrl.isNotEmpty) {
            songs.add(track);
          }
        } catch (songError) {
          // Skip songs that can't be converted
          continue;
        }
      }

      state = AsyncValue.data(songs);
    } catch (e) {
      state = AsyncValue.error(
        'Failed to load album songs: ${e.toString()}',
        StackTrace.current,
      );
    }
  }

  //! Convert SongResponse to HomeMusicTrackModel
  HomeMusicTrackModel? _songResponseToTrack(SongResponse song) {
    try {
      final id = song.id;
      if (id.isEmpty) return null;

      var imageUrl = '';
      if (song.image != null && song.image!.isNotEmpty) {
        final image = song.image!.last;
        imageUrl = image.link;
      }

      var mediaUrl = '';
      if (song.downloadUrl != null && song.downloadUrl!.isNotEmpty) {
        final download = song.downloadUrl!.first;
        mediaUrl = download.link;
      }

      if (mediaUrl.isEmpty) return null;

      var duration = 0;
      try {
        duration = int.tryParse(song.duration) ?? 180;
      } catch (e) {
        duration = 180;
      }

      final title = song.name ?? 'Unknown Song';

      var artist = 'Unknown Artist';
      try {
        if (song.primaryArtists.isNotEmpty) {
          artist = song.primaryArtists;
        }
      } catch (e) {
        artist = 'Unknown Artist';
      }

      final album = song.album.name.isEmpty ? 'Unknown Album' : song.album.name;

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

/// Family provider for fetching album songs with AsyncValue
/// Usage: asyncAlbumSongsProvider.family('albumId')
final StateNotifierProviderFamily<
  AsyncAlbumSongsNotifier,
  AsyncValue<List<HomeMusicTrackModel>>,
  String
>
asyncAlbumSongsProvider =
    StateNotifierProvider.family<
      AsyncAlbumSongsNotifier,
      AsyncValue<List<HomeMusicTrackModel>>,
      String
    >(
      (ref, albumId) {
        return AsyncAlbumSongsNotifier();
      },
    );
