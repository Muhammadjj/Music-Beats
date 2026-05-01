import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:music_beats/core/network/export.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/library_music/data/datasources/library_local_data_source_impl.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/library_music/data/models/favorite_song_model.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/library_music/domain/entities/favorite_song_entity.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/library_music/domain/repositories/library_repository.dart';

/// Implementation of LibraryRepository
/// Wraps datasource operations in Either for error handling
/// Converts models to entities (data layer to domain layer)
class LibraryRepositoryImpl implements LibraryRepository {
  LibraryRepositoryImpl({required LibraryLocalDataSourceImpl localDataSource})
    : _localDataSource = localDataSource;
  final LibraryLocalDataSourceImpl _localDataSource;

  @override
  Future<Either<Failure, List<FavoriteSongEntity>>> getFavoriteSongs() async {
    try {
      // Get models from datasource
      final models = _localDataSource.getFavoriteSongs();

      // Convert models to entities
      final entities = models.map((model) => model.toEntity()).toList()
        // Sort by addedDate descending (newest first)
        ..sort((a, b) => b.addedDate.compareTo(a.addedDate));

      log(
        '✅ Repository: Got ${entities.length} favorites',
        name: 'LibraryRepo',
      );

      return Right(entities);
    } catch (e) {
      log('❌ Exception in getFavoriteSongs: $e', name: 'LibraryRepo');
      return Left(ErrorHandler.handle(e).failure!);
    }
  }

  @override
  Future<Either<Failure, void>> addFavoriteSong(
    FavoriteSongEntity entity,
  ) async {
    try {
      // Convert entity to model
      final model = FavoriteSongModel.fromEntity(entity);

      // Save to datasource
      await _localDataSource.addFavoriteSong(model);

      log(
        '✅ Repository: Added favorite ${entity.songTitle}',
        name: 'LibraryRepo',
      );

      return const Right(null);
    } catch (e) {
      log('❌ Exception in addFavoriteSong: $e', name: 'LibraryRepo');
      return Left(ErrorHandler.handle(e).failure!);
    }
  }

  @override
  Future<Either<Failure, void>> removeFavoriteSong(String songId) async {
    try {
      await _localDataSource.removeFavoriteSong(songId);

      log('✅ Repository: Removed favorite $songId', name: 'LibraryRepo');

      return const Right(null);
    } catch (e) {
      log('❌ Exception in removeFavoriteSong: $e', name: 'LibraryRepo');
      return Left(ErrorHandler.handle(e).failure!);
    }
  }

  @override
  Future<Either<Failure, bool>> isSongFavorited(String songId) async {
    try {
      final isFav = _localDataSource.isSongFavorited(songId);
      log('✅ Repository: Checked if favorited: $isFav', name: 'LibraryRepo');
      return Right(isFav);
    } catch (e) {
      log('❌ Exception in isSongFavorited: $e', name: 'LibraryRepo');
      return Left(ErrorHandler.handle(e).failure!);
    }
  }

  @override
  Future<Either<Failure, void>> clearAllFavorites() async {
    try {
      await _localDataSource.clearAllFavorites();
      log('✅ Repository: Cleared all favorites', name: 'LibraryRepo');
      return const Right(null);
    } catch (e) {
      log('❌ Exception in clearAllFavorites: $e', name: 'LibraryRepo');
      return Left(ErrorHandler.handle(e).failure!);
    }
  }
}
