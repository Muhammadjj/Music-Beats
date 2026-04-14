import 'dart:developer' as developer;

import 'package:music_beats/feature/music_bottom_bar_screens/home_music/data/models/track_model.dart';
import 'package:music_beats/feature/music_player/domain/models/song_model.dart';

/// Extension to convert TrackModel to Song for the music player
extension TrackToSongExtension on TrackModel {
  /// Convert TrackModel to Song with actual music URL from API
  Song toSong() {
    developer.log(
      '🎵 Converting: "$title" | downloadUrl: ${downloadUrl.isEmpty ? '❌ EMPTY!' : '✅ EXISTS'}',
      name: 'Track-To-Song',
    );

    return Song(
      id: id,
      title: title,
      artist: artist,
      album: album,
      albumArtUrl: imageUrl,
      duration: Duration(seconds: duration),
      songUrl: downloadUrl, // Use actual URL from API
      dateAdded: DateTime.now(),
      isFavorite: false,
      playCount: 0,
    );
  }

  /// Convert multiple tracks to songs
  static List<Song> trackListToSongList(List<TrackModel> tracks) {
    return tracks.map((track) => track.toSong()).toList();
  }
}
