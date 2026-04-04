/// Offline Song Entity
class OfflineSong {
  final String title;
  final String artist;
  final String size;
  final String duration;

  OfflineSong({
    required this.title,
    required this.artist,
    required this.size,
    required this.duration,
  });

  /// Convert to Map for data operations
  Map<String, String> toMap() => {
    'title': title,
    'artist': artist,
    'size': size,
    'duration': duration,
  };

  /// Factory constructor from Map
  factory OfflineSong.fromMap(Map<String, String> map) => OfflineSong(
    title: map['title'] ?? '',
    artist: map['artist'] ?? '',
    size: map['size'] ?? '0 MB',
    duration: map['duration'] ?? '0:00',
  );
}
