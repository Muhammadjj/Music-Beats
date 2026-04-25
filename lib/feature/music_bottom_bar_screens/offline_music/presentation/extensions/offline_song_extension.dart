import 'dart:developer' as developer;

import 'package:music_beats/feature/music_bottom_bar_screens/offline_music/data/models/offline_song_model.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/offline_music/domain/entities/offline_song_entity.dart';
import 'package:music_beats/feature/music_player/domain/models/music_player_song_model.dart';

/// Extension to convert between offline song models
extension OfflineSongExtension on OfflineSongEntity {
  /// Convert to OfflineSongModel (if needed for data layer operations)
  OfflineSongModel toModel() {
    developer.log(
      'OfflineSongEntity -> OfflineSongModel : $id',
      name: 'OfflineMusicExtension',
    );

    return OfflineSongModel(
      id: id,
      title: title,
      artist: artist,
      album: album,
      albumArtUrl: albumArtUrl,
      duration: duration,
      filePath: filePath,
      fileSize: fileSize,
      dateAdded: dateAdded,
      isDuplicate: isDuplicate,
    );
  }

  /// Convert to MusicPlayerSongModel for playback
  MusicPlayerSongModel toMusicPlayerSong() {
    developer.log(
      'OfflineSongEntity -> MusicPlayerSongModel : $id',
      name: 'OfflineMusicExtension',
    );

    return MusicPlayerSongModel(
      id: id,
      title: title,
      artist: artist,
      album: album,
      albumArtUrl: albumArtUrl,
      duration: duration,
      songUrl: Uri.file(filePath).toString(),
      dateAdded: dateAdded,
      isFavorite: false,
      playCount: 0,
    );
  }
}

/// Extension on OfflineSongModel
extension OfflineSongModelExtension on OfflineSongModel {
  /// Convert to MusicPlayerSongModel for playback
  MusicPlayerSongModel toMusicPlayerSong() {
    developer.log(
      'OfflineSongModel -> MusicPlayerSongModel : $id',
      name: 'OfflineMusicExtension',
    );

    return MusicPlayerSongModel(
      id: id,
      title: title,
      artist: artist,
      album: album,
      albumArtUrl: albumArtUrl,
      duration: duration,
      songUrl: Uri.file(filePath).toString(),
      dateAdded: dateAdded,
      isFavorite: false,
      playCount: 0,
    );
  }
}
