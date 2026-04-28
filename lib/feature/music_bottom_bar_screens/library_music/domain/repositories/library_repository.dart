// ignore_for_file: unintended_html_in_doc_comment

import 'package:dartz/dartz.dart';
import 'package:music_beats/core/network/export.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/library_music/domain/entities/favorite_song_entity.dart';

/// Abstract repository for library/favorites operations
/// Following clean architecture pattern with Either<Failure, T> return types
abstract class LibraryRepository {
  /// Get all favorited songs
  /// Returns Either<Failure, List<FavoriteSongEntity>>
  /// Left: Failure if operation fails
  /// Right: List of favorited songs (empty if none)
  Future<Either<Failure, List<FavoriteSongEntity>>> getFavoriteSongs();

  /// Add a song to favorites
  /// [entity] - The song to add to favorites
  /// Returns Either<Failure, void>
  Future<Either<Failure, void>> addFavoriteSong(FavoriteSongEntity entity);

  /// Remove a song from favorites
  /// [songId] - ID of song to remove
  /// Returns Either<Failure, void>
  Future<Either<Failure, void>> removeFavoriteSong(String songId);

  /// Check if a song is in favorites
  /// [songId] - ID to check
  /// Returns Either<Failure, bool>
  Future<Either<Failure, bool>> isSongFavorited(String songId);

  /// Clear all favorites (optional - for future use)
  /// Returns Either<Failure, void>
  Future<Either<Failure, void>> clearAllFavorites();
}
