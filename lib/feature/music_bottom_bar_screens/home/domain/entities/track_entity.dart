class TrackEntity {
  final String id;
  final String title;
  final String artist;
  final String album;
  final String imageUrl;
  final int duration;
  final String songId;
  final String downloadUrl;

  const TrackEntity({
    required this.id,
    required this.title,
    required this.artist,
    required this.album,
    required this.imageUrl,
    required this.duration,
    required this.songId,
    required this.downloadUrl,
  });
}
