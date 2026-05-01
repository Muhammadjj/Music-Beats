import 'package:music_beats/feature/music_bottom_bar_screens/library_music/data/models/favorite_song_model.dart';

/// Abstract local data source for library/favorites
/// All operations are synchronous (Hive is fast for local storage)
abstract class LibraryLocalDataSource {
  /// Get all favorite songs from Hive box
  /// Throws HiveError if box not initialized
  List<FavoriteSongModel> getFavoriteSongs();

  /// Add song to favorites box
  /// If songId already exists, updates the existing entry
  /// Throws HiveError if operation fails
  Future<void> addFavoriteSong(FavoriteSongModel model);

  /// Remove song from favorites by ID
  /// If songId not found, does nothing
  /// Throws HiveError if operation fails
  Future<void> removeFavoriteSong(String songId);

  /// Check if song exists in favorites
  /// Returns bool immediately
  bool isSongFavorited(String songId);

  /// Get count of favorited songs
  int getFavoritesCount();

  /// Clear all songs from favorites
  /// Throws HiveError if operation fails
  Future<void> clearAllFavorites();
}
