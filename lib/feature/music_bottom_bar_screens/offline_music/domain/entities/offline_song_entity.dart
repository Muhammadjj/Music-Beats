class OfflineSongEntity {
  const OfflineSongEntity({
    required this.id,
    required this.title,
    required this.artist,
    required this.album,
    required this.albumArtUrl,
    required this.duration,
    required this.filePath,
    required this.fileSize,
    required this.dateAdded,
    this.isDuplicate = false,
  });
  final String id;
  final String title;
  final String artist;
  final String album;
  final String albumArtUrl;
  final Duration duration;
  final String filePath;
  final String fileSize;
  final DateTime dateAdded;
  final bool isDuplicate;

  OfflineSongEntity copyWith({
    String? id,
    String? title,
    String? artist,
    String? album,
    String? albumArtUrl,
    Duration? duration,
    String? filePath,
    String? fileSize,
    DateTime? dateAdded,
    bool? isDuplicate,
  }) {
    return OfflineSongEntity(
      id: id ?? this.id,
      title: title ?? this.title,
      artist: artist ?? this.artist,
      album: album ?? this.album,
      albumArtUrl: albumArtUrl ?? this.albumArtUrl,
      duration: duration ?? this.duration,
      filePath: filePath ?? this.filePath,
      fileSize: fileSize ?? this.fileSize,
      dateAdded: dateAdded ?? this.dateAdded,
      isDuplicate: isDuplicate ?? this.isDuplicate,
    );
  }

  @override
  String toString() {
    return 'OfflineSongEntity(id: $id, title: $title, artist: $artist, filePath: $filePath)';
  }
}
