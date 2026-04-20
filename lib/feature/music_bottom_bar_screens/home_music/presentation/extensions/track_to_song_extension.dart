import 'dart:developer' as developer;

import 'package:music_beats/feature/music_bottom_bar_screens/home_music/data/models/track_model.dart';
import 'package:music_beats/feature/music_player/domain/models/music_player_song_model.dart';

extension TrackToSongExtension on HomeMusicTrackModel {
  MusicPlayerSongModel toSong() {
    developer.log(
      '🎵 Converting: "$title" | downloadUrl: ${downloadUrl.isEmpty ? '❌ EMPTY!' : '✅ EXISTS'}',
      name: 'Track-To-Song',
    );
    return MusicPlayerSongModel(
      id: id,
      title: title,
      artist: artist,
      album: album,
      albumArtUrl: imageUrl,
      duration: Duration(seconds: duration),
      songUrl: downloadUrl,
      dateAdded: DateTime.now(),
      isFavorite: false,
      playCount: 0,
    );
  }

  static List<MusicPlayerSongModel> trackListToSongList(
    List<HomeMusicTrackModel> tracks,
  ) {
    return tracks.map((track) => track.toSong()).toList();
  }
}
