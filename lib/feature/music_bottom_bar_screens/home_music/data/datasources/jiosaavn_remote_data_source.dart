import 'dart:developer';

import 'package:jiosaavn/jiosaavn.dart';
import 'package:music_beats/core/network/export.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home_music/data/models/track_model.dart';

abstract class JioSaavnRemoteDataSource {
  Future<List<AlbumResponse>> getTopCharts();
  Future<List<HomeMusicTrackModel>> getDailyTrending();
  Future<HomeMusicTrackModel?> searchSongByTitleAndArtist(
    String title,
    String artist,
  );
}

class JioSaavnRemoteDataSourceImpl implements JioSaavnRemoteDataSource {
  JioSaavnRemoteDataSourceImpl() {
    _jiosaavn = JioSaavnClient();
  }
  late final JioSaavnClient _jiosaavn;

  @override
  Future<List<AlbumResponse>> getTopCharts() async {
    try {
      final allAlbums = <AlbumResponse>[];
      final seenIds = <String>{};

      // List of search queries to get variety
      final searchQueries = [
        'bollywood',
        'hindi',
        'top 50',
        'trending',
        'pop',
        'romantic',
        'party',
        'indian',
        'rock',
        'hip hop',
        'classic',
      ];

      for (final query in searchQueries) {
        try {
          final searchResponse = await _jiosaavn.search.albums(query);
          final searchResults = (searchResponse.results) as List;

          if (searchResults.isEmpty) continue;

          for (final result in searchResults) {
            try {
              final album = result as AlbumResponse;
              if (!seenIds.contains(album.id)) {
                seenIds.add(album.id);
                allAlbums.add(album);
              }
            } catch (e) {
              continue;
            }
          }
        } catch (e) {
          continue;
        }
      }

      return allAlbums;
    } catch (e) {
      return [];
    }
  }

  @override
  Future<List<HomeMusicTrackModel>> getDailyTrending() async {
    try {
      final allTracks = <HomeMusicTrackModel>[];
      final seenIds = <String>{};

      // List of trending search queries
      final trendingQueries = [
        'trending',
        'viral',
        'latest',
        'new releases',
        'hits',
      ];

      for (final query in trendingQueries) {
        try {
          final searchResponse = await _jiosaavn.search.songs(query);
          final searchResults = (searchResponse.results) as List;

          if (searchResults.isEmpty) continue;

          // Extract IDs and avoid duplicates
          final ids = <String>[];
          for (final result in searchResults) {
            try {
              final id = (result as dynamic).id?.toString() ?? '';
              if (id.isNotEmpty && !seenIds.contains(id)) {
                ids.add(id);
                seenIds.add(id);
              }
            } catch (e) {
              continue;
            }
          }

          if (ids.isEmpty) continue;

          // Fetch full song details
          final fullSongs = await _jiosaavn.songs.detailsById(ids);

          for (final song in fullSongs) {
            try {
              final track = _songResponseToTrack(song);
              if (track != null && track.downloadUrl.isNotEmpty) {
                allTracks.add(track);
              }
            } on Failure catch (e) {
              log(
                'Error fetching daily trending songs: ${e.message}',
                error: e,
              );
              continue;
            }
          }
        } on Failure catch (e) {
          log('Error fetching daily trending songs: ${e.message}', error: e);
          continue;
        }
      }

      return allTracks;
    } on Failure catch (e) {
      log('Error fetching daily trending songs: ${e.message}', error: e);
      return [];
    }
  }

  //! Search song by title and artist (for enriching Billboard charts)
  @override
  Future<HomeMusicTrackModel?> searchSongByTitleAndArtist(
    String title,
    String artist,
  ) async {
    try {
      final searchQuery = '$title $artist';
      final searchResponse = await _jiosaavn.search.songs(searchQuery);
      final searchResults = (searchResponse.results) as List;

      if (searchResults.isEmpty) {
        log('No JioSaavn results for: $searchQuery', name: 'JioSaavn');
        return null;
      }

      // Get first result ID
      final firstResult = searchResults.first as dynamic;
      final id = firstResult.id?.toString() ?? '';

      if (id.isEmpty) return null;

      // Fetch full song details
      final fullSongs = await _jiosaavn.songs.detailsById([id]);

      if (fullSongs.isEmpty) return null;

      final track = _songResponseToTrack(fullSongs.first);
      return track;
    } catch (e) {
      log(
        'Error searching song by title/artist: $e',
        name: 'JioSaavn',
        error: e,
      );
      return null;
    }
  }

  //! Convert SongResponse to HomeMusicTrackModel (from full song details)
  HomeMusicTrackModel? _songResponseToTrack(SongResponse song) {
    try {
      // Extract image URL from DownloadLink list
      var imageUrl = '';
      if (song.image != null && song.image!.isNotEmpty) {
        // Try to get the highest quality image
        final image = song.image!.isNotEmpty ? song.image!.last : null;
        imageUrl = image?.link ?? '';
      }

      // Extract download URL from DownloadLink list
      var mediaUrl = '';
      if (song.downloadUrl != null && song.downloadUrl!.isNotEmpty) {
        // Get the first/highest quality download link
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

      return HomeMusicTrackModel(
        id: song.id,
        title: song.name ?? 'Unknown Song',
        artist: song.primaryArtists.isEmpty
            ? 'Unknown Artist'
            : song.primaryArtists,
        album: song.album.name.isEmpty ? 'Unknown Album' : song.album.name,
        imageUrl: imageUrl,
        duration: duration,
        songId: song.id,
        downloadUrl: mediaUrl,
      );
    } catch (e) {
      return null;
    }
  }
}
