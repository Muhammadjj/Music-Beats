import 'package:dartz/dartz.dart';
import 'package:music_beats/core/network/export.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/library_music/domain/entities/favorite_song_entity.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/library_music/domain/repositories/library_repository.dart';

/// Get all favorite songs
class GetFavoritesUseCase {
  GetFavoritesUseCase({required this.repository});
  final LibraryRepository repository;

  /// Returns list of favorite songs or failure
  Future<Either<Failure, List<FavoriteSongEntity>>> call() async {
    return repository.getFavoriteSongs();
  }
}

/// Add a song to favorites
class AddFavoriteUseCase {
  AddFavoriteUseCase({required this.repository});
  final LibraryRepository repository;

  /// Add [entity] to favorites
  Future<Either<Failure, void>> call(FavoriteSongEntity entity) async {
    return repository.addFavoriteSong(entity);
  }
}

/// Remove a song from favorites
class RemoveFavoriteUseCase {
  RemoveFavoriteUseCase({required this.repository});
  final LibraryRepository repository;

  /// Remove favorite by [songId]
  Future<Either<Failure, void>> call(String songId) async {
    return repository.removeFavoriteSong(songId);
  }
}

/// Check if a song is favorited
class IsSongFavoritedUseCase {
  IsSongFavoritedUseCase({required this.repository});
  final LibraryRepository repository;

  /// Check if song with [songId] is favorited
  Future<Either<Failure, bool>> call(String songId) async {
    return repository.isSongFavorited(songId);
  }
}

/// Clear all favorites
class ClearFavoritesUseCase {
  ClearFavoritesUseCase({required this.repository});
  final LibraryRepository repository;

  /// Clear all favorites
  Future<Either<Failure, void>> call() async {
    return repository.clearAllFavorites();
  }
}
