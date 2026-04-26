import 'dart:convert';

import 'package:music_beats/feature/music_bottom_bar_screens/offline_music/domain/entities/offline_song_entity.dart';
import 'package:music_beats/feature/music_player/domain/models/music_player_song_model.dart';

class OfflineSongModel extends OfflineSongEntity {
  const OfflineSongModel({
    required super.id,
    required super.title,
    required super.artist,
    required super.album,
    required super.albumArtUrl,
    required super.duration,
    required super.filePath,
    required super.fileSize,
    required super.dateAdded,
    super.isDuplicate = false,
  });

  /// Parse from JSON file
  factory OfflineSongModel.fromJson(Map<String, dynamic> json) {
    return OfflineSongModel(
      id: json['id'] as String? ?? '',
      title: json['title'] as String? ?? 'Unknown',
      artist: json['artist'] as String? ?? 'Unknown Artist',
      album: json['album'] as String? ?? 'Unknown Album',
      albumArtUrl: json['albumArtUrl'] as String? ?? '',
      duration: Duration(seconds: json['duration'] as int? ?? 0),
      filePath: json['filePath'] as String? ?? '',
      fileSize: json['fileSize'] as String? ?? '0 MB',
      dateAdded: json['dateAdded'] != null
          ? DateTime.parse(json['dateAdded'] as String)
          : DateTime.now(),
      isDuplicate: json['isDuplicate'] as bool? ?? false,
    );
  }

  /// Create from JSON string
  factory OfflineSongModel.fromJsonString(String jsonString) {
    final json = jsonDecode(jsonString) as Map<String, dynamic>;
    return OfflineSongModel.fromJson(json);
  }

  /// Convert to JSON for storing in file system
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'artist': artist,
      'album': album,
      'albumArtUrl': albumArtUrl,
      'duration': duration.inSeconds,
      'filePath': filePath,
      'fileSize': fileSize,
      'dateAdded': dateAdded.toIso8601String(),
      'isDuplicate': isDuplicate,
    };
  }

  /// Convert to MusicPlayerSongModel for playback
  MusicPlayerSongModel toMusicPlayerSong() {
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

  /// Convert to JSON string
  String toJsonString() {
    return jsonEncode(toJson());
  }

  @override
  String toString() {
    return 'OfflineSongModel(id: $id, title: $title, artist: $artist, fileSize: $fileSize)';
  }
}
