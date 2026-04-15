class MusicPlayerSongModel {
  const MusicPlayerSongModel({
    required this.id,
    required this.title,
    required this.artist,
    required this.album,
    required this.albumArtUrl,
    required this.duration,
    required this.songUrl,
    required this.dateAdded,
    this.isFavorite = false,
    this.playCount = 0,
  });
  final String id;
  final String title;
  final String artist;
  final String album;
  final String albumArtUrl;
  final Duration duration;
  final String songUrl;
  final bool isFavorite;
  final DateTime dateAdded;
  final int playCount;

  MusicPlayerSongModel copyWith({
    String? id,
    String? title,
    String? artist,
    String? album,
    String? albumArtUrl,
    Duration? duration,
    String? songUrl,
    bool? isFavorite,
    DateTime? dateAdded,
    int? playCount,
  }) {
    return MusicPlayerSongModel(
      id: id ?? this.id,
      title: title ?? this.title,
      artist: artist ?? this.artist,
      album: album ?? this.album,
      albumArtUrl: albumArtUrl ?? this.albumArtUrl,
      duration: duration ?? this.duration,
      songUrl: songUrl ?? this.songUrl,
      isFavorite: isFavorite ?? this.isFavorite,
      dateAdded: dateAdded ?? this.dateAdded,
      playCount: playCount ?? this.playCount,
    );
  }
}
