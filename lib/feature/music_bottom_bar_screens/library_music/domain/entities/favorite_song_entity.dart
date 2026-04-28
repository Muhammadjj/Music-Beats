/// Represents a favorited song in the user's library
/// Stores essential song info locally with timestamp for sorting
class FavoriteSongEntity {
  const FavoriteSongEntity({
    /// Unique identifier for the song (from MusicPlayerSongModel.id)
    required this.songId,

    /// Song title from metadata
    required this.songTitle,

    /// Artist name from metadata
    required this.artistName,

    /// When user added to favorites (for sorting by "Recently Added")
    required this.addedDate,

    /// Song duration for display
    required this.duration,
    required this.songUrl, // Optional: URL to the song file (if needed for playback)
    /// Album cover URL (might be null for offline songs)
    this.imageUrl,
  });

  final String songId;
  final String songTitle;
  final String artistName;
  final String? imageUrl;
  final DateTime addedDate;
  final Duration duration;
  final String?
  songUrl; // Optional: URL to the song file (if needed for playback)

  /// Check if two entities are equal (by songId)
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FavoriteSongEntity &&
          runtimeType == other.runtimeType &&
          songId == other.songId;

  @override
  int get hashCode => songId.hashCode;
}
