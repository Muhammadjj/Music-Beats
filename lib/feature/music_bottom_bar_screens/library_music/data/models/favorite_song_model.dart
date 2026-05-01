import 'package:hive_ce/hive.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/library_music/domain/entities/favorite_song_entity.dart';

part 'favorite_song_model.g.dart';

/// Hive model for favorited songs
/// Will be persisted to local Hive database
/// @HiveType(typeId: 1) - tells Hive this model has type ID 1
/// Make sure typeId doesn't conflict with other models in your app
@HiveType(typeId: 1)
class FavoriteSongModel {
  FavoriteSongModel({
    required this.songId,
    required this.songTitle,
    required this.artistName,
    required this.addedDate,
    required this.duration,
    required this.songUrl,
    this.imageUrl,
  });

  /// Create model from domain entity
  /// Used when saving favorites to Hive
  factory FavoriteSongModel.fromEntity(FavoriteSongEntity entity) {
    return FavoriteSongModel(
      songId: entity.songId,
      songTitle: entity.songTitle,
      artistName: entity.artistName,
      imageUrl: entity.imageUrl,
      addedDate: entity.addedDate,
      duration: entity.duration.inMilliseconds,
      songUrl: entity.songUrl,
    );
  }

  /// Create model from MusicPlayerSongModel (from music_player domain)
  /// This is the main way we create favorites when user taps heart
  factory FavoriteSongModel.fromMusicPlayerSong({
    required String songId,
    required String title,
    required String artist,
    required String albumArtUrl,
    required Duration duration,
  }) {
    return FavoriteSongModel(
      songId: songId,
      songTitle: title,
      artistName: artist,
      imageUrl: albumArtUrl,
      addedDate: DateTime.now(),
      duration: duration.inMilliseconds,
      songUrl: null, // Optional: We don't store songUrl in Hive for now
    );
  }

  /// Unique song identifier (PRIMARY KEY)
  /// @HiveField(0) - stores at field index 0 in Hive
  @HiveField(0)
  final String songId;

  /// Song title for display
  @HiveField(1)
  final String songTitle;

  /// Artist name for display
  @HiveField(2)
  final String artistName;

  /// Album art URL (nullable)
  @HiveField(3)
  final String? imageUrl;

  /// Timestamp when added to favorites (for sorting)
  @HiveField(4)
  final DateTime addedDate;

  /// Song duration in milliseconds
  @HiveField(5)
  final int duration; // Store as int (Duration.inMilliseconds)

  @HiveField(6)
  String? songUrl; // Optional: URL to the song file (if needed for playback

  /// Convert Hive model to domain entity
  /// This is how we return data from data layer to domain
  FavoriteSongEntity toEntity() {
    return FavoriteSongEntity(
      songId: songId,
      songTitle: songTitle,
      artistName: artistName,
      imageUrl: imageUrl,
      addedDate: addedDate,
      duration: Duration(milliseconds: duration),
      songUrl: songUrl, // Optional: We don't store songUrl in Hive for now
    );
  }

  /// Copy with method for immutability
  FavoriteSongModel copyWith({
    String? songId,
    String? songTitle,
    String? artistName,
    String? imageUrl,
    DateTime? addedDate,
    int? duration,
    String? songUrl,
  }) {
    return FavoriteSongModel(
      songId: songId ?? this.songId,
      songTitle: songTitle ?? this.songTitle,
      artistName: artistName ?? this.artistName,
      imageUrl: imageUrl ?? this.imageUrl,
      addedDate: addedDate ?? this.addedDate,
      duration: duration ?? this.duration,
      songUrl: songUrl ?? this.songUrl,
    );
  }

  @override
  String toString() =>
      'FavoriteSongModel(songId: $songId, title: $songTitle, artist: $artistName)';
}
