import 'dart:developer';

import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/library_music/data/datasources/library_local_data_source.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/library_music/data/models/favorite_song_model.dart';

class LibraryLocalDataSourceImpl implements LibraryLocalDataSource {
  ///! Hive box name for storing favorites
  static const String _boxName = 'favorites_box';

  /// Initialize the Hive box
  /// Call this in your app initialization (main.dart or app setup)
  /// Should be called once during app startup
  Future<void> init() async {
    try {
      if (!Hive.isAdapterRegistered(1)) {
        Hive.registerAdapter(FavoriteSongModelAdapter());
      }

      if (!Hive.isBoxOpen(_boxName)) {
        await Hive.openBox<FavoriteSongModel>(_boxName);
      }
      log('✅ Favorites box initialized', name: 'LibraryDataSource');
    } catch (e) {
      log(
        '❌ Failed to initialize favorites box: $e',
        name: 'LibraryDataSource',
      );
      rethrow;
    }
  }

  /// Check if box is initialized
  bool get isInitialized => Hive.isBoxOpen(_boxName);

  //! Lazy getter - ensures box is always available
  Box<FavoriteSongModel> get box {
    if (!isInitialized) {
      throw Exception(
        'Favorites box not initialized. Call init() first in main.dart',
      );
    }
    return Hive.box<FavoriteSongModel>(_boxName);
  }

  @override
  List<FavoriteSongModel> getFavoriteSongs() {
    try {
      // Get all values from box, convert to list
      final songs = box.values.toList();
      log(
        '📚 Retrieved ${songs.length} favorite songs',
        name: 'LibraryDataSource',
      );
      return songs;
    } catch (e) {
      log('❌ Error getting favorites: $e', name: 'LibraryDataSource');
      rethrow;
    }
  }

  @override
  Future<void> addFavoriteSong(FavoriteSongModel model) async {
    try {
      // Use songId as the key in Hive box
      // If songId already exists, it will update
      await box.put(model.songId, model);
      log('💾 Added favorite: ${model.songTitle}', name: 'LibraryDataSource');
    } catch (e) {
      log('❌ Error adding favorite: $e', name: 'LibraryDataSource');
      rethrow;
    }
  }

  @override
  Future<void> removeFavoriteSong(String songId) async {
    try {
      // Delete by key (songId)
      await box.delete(songId);
      log('🗑️  Removed favorite: $songId', name: 'LibraryDataSource');
    } catch (e) {
      log('❌ Error removing favorite: $e', name: 'LibraryDataSource');
      rethrow;
    }
  }

  @override
  bool isSongFavorited(String songId) {
    try {
      // Check if key exists in box
      return box.containsKey(songId);
    } catch (e) {
      log('❌ Error checking favorite: $e', name: 'LibraryDataSource');
      return false;
    }
  }

  @override
  int getFavoritesCount() {
    try {
      return box.length;
    } catch (e) {
      log('❌ Error getting favorites count: $e', name: 'LibraryDataSource');
      return 0;
    }
  }

  @override
  Future<void> clearAllFavorites() async {
    try {
      await box.clear();
      log('🧹 Cleared all favorites', name: 'LibraryDataSource');
    } catch (e) {
      log('❌ Error clearing favorites: $e', name: 'LibraryDataSource');
      rethrow;
    }
  }

  /// Dispose/close the box when app closes
  /// Call this in your app cleanup
  Future<void> dispose() async {
    try {
      if (Hive.isBoxOpen(_boxName)) {
        await Hive.box<FavoriteSongModel>(_boxName).close();
      }
      log('📪 Favorites box closed', name: 'LibraryDataSource');
    } catch (e) {
      log('❌ Error closing box: $e', name: 'LibraryDataSource');
    }
  }
}
