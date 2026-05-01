import 'dart:developer' as developer;

import 'package:dartz/dartz.dart';
import 'package:music_beats/core/network/export.dart';
import 'package:music_beats/core/utils/type_def.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/offline_music/data/datasources/offline_music_local_data_source.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/offline_music/data/models/offline_song_model.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/offline_music/domain/entities/offline_song_entity.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/offline_music/domain/repositories/offline_music_repository.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/offline_music/domain/usecases/download_offline_song_usecase.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/offline_music/domain/usecases/import_offline_songs_usecase.dart';

class OfflineMusicRepositoryImpl implements OfflineMusicRepository {
  const OfflineMusicRepositoryImpl(this._localDataSource);

  final OfflineMusicLocalDataSource _localDataSource;

  @override
  ResultFuture<List<OfflineSongEntity>> fetchAllOfflineSongs() async {
    try {
      developer.log(
        'fetchAllOfflineSongs() repository call',
        name: 'OfflineMusicRepository',
      );

      final result = await _localDataSource.fetchAllOfflineSongs();

      developer.log(
        'fetchAllOfflineSongs() repository result count: ${result.length}',
        name: 'OfflineMusicRepository',
      );

      return Right(result);
    } catch (e) {
      developer.log(
        'fetchAllOfflineSongs() repository failed: $e',
        name: 'OfflineMusicRepository',
        error: e,
      );
      final failure = ErrorHandler.handle(e).failure;
      return Left(failure ?? CacheFailure(code: 500, message: e.toString()));
    }
  }

  @override
  ResultFuture<bool> deleteOfflineSong(OfflineSongEntity song) async {
    try {
      developer.log(
        'deleteOfflineSong() repository call for ${song.id}',
        name: 'OfflineMusicRepository',
      );

      // Cast to OfflineSongModel for data source compatibility
      final songModel = OfflineSongModel(
        id: song.id,
        title: song.title,
        artist: song.artist,
        album: song.album,
        albumArtUrl: song.albumArtUrl,
        duration: song.duration,
        filePath: song.filePath,
        fileSize: song.fileSize,
        dateAdded: song.dateAdded,
        isDuplicate: song.isDuplicate,
      );
      final result = await _localDataSource.deleteOfflineSong(songModel);

      developer.log(
        'deleteOfflineSong() repository result for ${song.id}: $result',
        name: 'OfflineMusicRepository',
      );

      return Right(result);
    } catch (e) {
      developer.log(
        'deleteOfflineSong() repository failed for ${song.id}: $e',
        name: 'OfflineMusicRepository',
        error: e,
      );
      final failure = ErrorHandler.handle(e).failure;
      return Left(failure ?? CacheFailure(code: 500, message: e.toString()));
    }
  }

  @override
  ResultFuture<bool> deleteAllOfflineSongs() async {
    try {
      developer.log(
        'deleteAllOfflineSongs() repository call',
        name: 'OfflineMusicRepository',
      );

      final result = await _localDataSource.deleteAllOfflineSongs();

      developer.log(
        'deleteAllOfflineSongs() repository result: $result',
        name: 'OfflineMusicRepository',
      );

      return Right(result);
    } catch (e) {
      developer.log(
        'deleteAllOfflineSongs() repository failed: $e',
        name: 'OfflineMusicRepository',
        error: e,
      );
      final failure = ErrorHandler.handle(e).failure;
      return Left(failure ?? CacheFailure(code: 500, message: e.toString()));
    }
  }

  @override
  ResultFuture<double> getTotalStorageUsed() async {
    try {
      developer.log(
        'getTotalStorageUsed() repository call',
        name: 'OfflineMusicRepository',
      );

      final result = await _localDataSource.getTotalStorageUsed();

      developer.log(
        'getTotalStorageUsed() repository result: $result',
        name: 'OfflineMusicRepository',
      );

      return Right(result);
    } catch (e) {
      developer.log(
        'getTotalStorageUsed() repository failed: $e',
        name: 'OfflineMusicRepository',
        error: e,
      );
      final failure = ErrorHandler.handle(e).failure;
      return Left(failure ?? CacheFailure(code: 500, message: e.toString()));
    }
  }

  @override
  ResultFuture<bool> isSongDownloaded(String songId) async {
    try {
      developer.log(
        'isSongDownloaded() repository call for $songId',
        name: 'OfflineMusicRepository',
      );

      final result = await _localDataSource.isSongDownloaded(songId);

      developer.log(
        'isSongDownloaded() repository result for $songId: $result',
        name: 'OfflineMusicRepository',
      );

      return Right(result);
    } catch (e) {
      developer.log(
        'isSongDownloaded() repository failed for $songId: $e',
        name: 'OfflineMusicRepository',
        error: e,
      );
      final failure = ErrorHandler.handle(e).failure;
      return Left(failure ?? CacheFailure(code: 500, message: e.toString()));
    }
  }

  @override
  ResultFuture<OfflineSongEntity> downloadOfflineSong(
    DownloadOfflineSongParams params,
  ) async {
    try {
      developer.log(
        'downloadOfflineSong() repository call for ${params.title}',
        name: 'OfflineMusicRepository',
      );

      final result = await _localDataSource.downloadOfflineSong(params);

      developer.log(
        'downloadOfflineSong() repository success: ${result.id}',
        name: 'OfflineMusicRepository',
      );

      return Right(result);
    } catch (e) {
      developer.log(
        'downloadOfflineSong() repository failed for ${params.title}: $e',
        name: 'OfflineMusicRepository',
        error: e,
      );
      final failure = ErrorHandler.handle(e).failure;
      return Left(failure ?? CacheFailure(code: 500, message: e.toString()));
    }
  }

  @override
  ResultFuture<ImportOfflineSongsResult> importOfflineSongs(
    ImportOfflineSongsParams params,
  ) async {
    try {
      developer.log(
        'importOfflineSongs() repository call with ${params.sourcePaths.length} source(s)',
        name: 'OfflineMusicRepository',
      );

      final result = await _localDataSource.importOfflineSongs(params);

      developer.log(
        'importOfflineSongs() repository imported=${result.importedCount}, alreadyImported=${result.alreadyImportedCount}, skipped=${result.skippedCount}',
        name: 'OfflineMusicRepository',
      );

      return Right(result);
    } catch (e) {
      developer.log(
        'importOfflineSongs() repository failed: $e',
        name: 'OfflineMusicRepository',
        error: e,
      );
      final failure = ErrorHandler.handle(e).failure;
      return Left(failure ?? CacheFailure(code: 500, message: e.toString()));
    }
  }

  @override
  ResultFuture<int> cleanupOrphanMetadata() async {
    try {
      developer.log(
        'cleanupOrphanMetadata() repository call',
        name: 'OfflineMusicRepository',
      );

      final result = await _localDataSource.cleanupOrphanMetadata();

      developer.log(
        'cleanupOrphanMetadata() repository result: $result',
        name: 'OfflineMusicRepository',
      );

      return Right(result);
    } catch (e) {
      developer.log(
        'cleanupOrphanMetadata() repository failed: $e',
        name: 'OfflineMusicRepository',
        error: e,
      );
      final failure = ErrorHandler.handle(e).failure;
      return Left(failure ?? CacheFailure(code: 500, message: e.toString()));
    }
  }
}
