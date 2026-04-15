import 'dart:developer' as developer;
import 'package:jiosaavn/jiosaavn.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home_music/data/models/playlist_model.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home_music/data/models/track_model.dart';

abstract class JioSaavnRemoteDataSource {
  Future<List<HomeMusicPlaylistModel>> getTrendingPlaylists();

  Future<List<HomeMusicTrackModel>> getTopCharts(int limit);

  Future<List<HomeMusicTrackModel>> getDailyTrending();
}

class JioSaavnRemoteDataSourceImpl implements JioSaavnRemoteDataSource {
  JioSaavnRemoteDataSourceImpl() {
    _jiosaavn = JioSaavnClient();
    developer.log(
      '🚀 JioSaavnRemoteDataSource initialized with jiosaavn package',
      name: 'JioSaavn-Init',
    );
  }
  late final JioSaavnClient _jiosaavn;

  @override
  Future<List<HomeMusicPlaylistModel>> getTrendingPlaylists() async {
    try {
      developer.log(
        '🎵 Fetching trending playlists...',
        name: 'JioSaavn-Playlists',
      );

      // For now, return empty list - focus on songs first
      final playlists = <HomeMusicPlaylistModel>[];

      developer.log(
        '📊 Playlists: Using empty list (focus on songs)',
        name: 'JioSaavn-Playlists',
      );

      return playlists;
    } catch (e) {
      developer.log(
        '❌ getTrendingPlaylists error: $e',
        name: 'JioSaavn-Playlists',
      );
      return [];
    }
  }

  @override
  Future<List<HomeMusicTrackModel>> getTopCharts(int limit) async {
    try {
      developer.log(
        '🎵 Fetching top charts (limit: $limit)...',
        name: 'JioSaavn-Charts',
      );

      // Search for bollywood songs
      final searchResponse = await _jiosaavn.search.songs('bollywood');

      final tracks = <HomeMusicTrackModel>[];

      // Extract search results (SearchSongResponse list)
      final searchResults = (searchResponse.results) as List;

      if (searchResults.isEmpty) {
        developer.log(
          '⚠️ No search results found',
          name: 'JioSaavn-Charts',
        );
        return [];
      }

      developer.log(
        '🔍 Found ${searchResults.length} search results',
        name: 'JioSaavn-Charts',
      );

      // Take only requested limit
      final limitedResults = searchResults.length > limit
          ? searchResults.sublist(0, limit)
          : searchResults;

      // Extract IDs from search results
      final ids = <String>[];
      for (final result in limitedResults) {
        try {
          // Use dynamic access since type info is lost after List cast
          final id = (result as dynamic).id?.toString() ?? '';
          if (id.isNotEmpty) {
            ids.add(id);
            developer.log(
              '📝 Extracted ID: $id',
              name: 'JioSaavn-Charts',
            );
          }
        } catch (e) {
          developer.log(
            '⚠️ Failed to extract ID: $e',
            name: 'JioSaavn-Charts',
          );
          continue;
        }
      }

      if (ids.isEmpty) {
        developer.log(
          '⚠️ No valid song IDs extracted',
          name: 'JioSaavn-Charts',
        );
        return [];
      }

      developer.log(
        '📝 Fetching full details for ${ids.length} songs...',
        name: 'JioSaavn-Charts',
      );

      // Fetch full song details using IDs
      final fullSongs = await _jiosaavn.songs.detailsById(ids);

      for (final song in fullSongs) {
        try {
          final track = _songResponseToTrack(song);
          if (track != null && track.downloadUrl.isNotEmpty) {
            tracks.add(track);
            developer.log(
              '✅ Chart Song: ${track.title} | URL: ✅',
              name: 'JioSaavn-Charts',
            );
          }
        } catch (e) {
          developer.log(
            '❌ Error processing chart song: $e',
            name: 'JioSaavn-Charts',
          );
          continue;
        }
      }

      developer.log(
        '📊 Total charts tracks: ${tracks.length}',
        name: 'JioSaavn-Charts',
      );

      return tracks;
    } catch (e) {
      developer.log(
        '❌ getTopCharts error: $e',
        name: 'JioSaavn-Charts',
      );
      return [];
    }
  }

  @override
  Future<List<HomeMusicTrackModel>> getDailyTrending() async {
    try {
      developer.log(
        '🎵 Fetching daily trending...',
        name: 'JioSaavn-Trending',
      );

      // Search for trending songs
      final searchResponse = await _jiosaavn.search.songs('trending');

      final tracks = <HomeMusicTrackModel>[];

      // Extract search results (SearchSongResponse list)
      final searchResults = (searchResponse.results) as List;

      if (searchResults.isEmpty) {
        developer.log(
          '⚠️ No trending search results found',
          name: 'JioSaavn-Trending',
        );
        return [];
      }

      developer.log(
        '🔍 Found ${searchResults.length} trending search results',
        name: 'JioSaavn-Trending',
      );

      // Take only 30 trending songs
      final limitedResults = searchResults.length > 30
          ? searchResults.sublist(0, 30)
          : searchResults;

      // Extract IDs from search results
      final ids = <String>[];
      for (final result in limitedResults) {
        try {
          // Use dynamic access since type info is lost after List cast
          final id = (result as dynamic).id?.toString() ?? '';
          if (id.isNotEmpty) {
            ids.add(id);
            developer.log(
              '📌 Extracted trending ID: $id',
              name: 'JioSaavn-Trending',
            );
          }
        } catch (e) {
          developer.log(
            '⚠️ Failed to extract ID from result: $e',
            name: 'JioSaavn-Trending',
          );
          continue;
        }
      }

      if (ids.isEmpty) {
        developer.log(
          '⚠️ No valid trending song IDs extracted',
          name: 'JioSaavn-Trending',
        );
        return [];
      }

      developer.log(
        '📝 Fetching full details for ${ids.length} trending songs...',
        name: 'JioSaavn-Trending',
      );

      // Fetch full song details using IDs
      final fullSongs = await _jiosaavn.songs.detailsById(ids);

      for (final song in fullSongs) {
        try {
          final track = _songResponseToTrack(song);
          if (track != null && track.downloadUrl.isNotEmpty) {
            tracks.add(track);
            developer.log(
              '✅ Trending: ${track.title}',
              name: 'JioSaavn-Trending',
            );
          }
        } catch (e) {
          developer.log(
            '❌ Error processing trending song: $e',
            name: 'JioSaavn-Trending',
          );
          continue;
        }
      }

      developer.log(
        '📊 Total trending: ${tracks.length}',
        name: 'JioSaavn-Trending',
      );

      return tracks;
    } catch (e) {
      developer.log(
        '❌ getDailyTrending error: $e',
        name: 'JioSaavn-Trending',
      );
      return [];
    }
  }

  // Helper: Convert SongResponse to HomeMusicTrackModel (from full song details)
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

      // If no media URL, skip this song
      if (mediaUrl.isEmpty) {
        developer.log(
          '⚠️ Song ${song.id} (${song.name}) has no media URL',
          name: 'JioSaavn-Song-Convert',
        );
        return null;
      }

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
      developer.log(
        '❌ Error converting SongResponse to track: $e',
        name: 'JioSaavn-Song-Convert',
      );
      return null;
    }
  }
}
