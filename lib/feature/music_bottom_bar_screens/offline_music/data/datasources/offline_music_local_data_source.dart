import 'dart:convert';
import 'dart:developer' as developer;
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:dio/dio.dart';
import 'package:music_beats/core/network/export.dart';
import 'package:music_beats/core/shared/file_manager/offline_music_file_manager.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/offline_music/data/models/offline_song_model.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/offline_music/domain/usecases/download_offline_song_usecase.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/offline_music/domain/usecases/import_offline_songs_usecase.dart';
import 'package:path/path.dart' as p;

abstract class OfflineMusicLocalDataSource {
  /// Fetch all offline songs from device storage
  Future<List<OfflineSongModel>> fetchAllOfflineSongs();

  /// Delete a specific offline song
  Future<bool> deleteOfflineSong(OfflineSongModel song);

  /// Delete all offline songs
  Future<bool> deleteAllOfflineSongs();

  /// Get total storage used
  Future<double> getTotalStorageUsed();

  /// Check if song is downloaded
  Future<bool> isSongDownloaded(String songId);

  /// Download a song and persist audio + metadata
  Future<OfflineSongModel> downloadOfflineSong(
    DownloadOfflineSongParams params,
  );

  /// Import selected device audio files into app storage
  Future<ImportOfflineSongsResult> importOfflineSongs(
    ImportOfflineSongsParams params,
  );

  /// Repair library by removing orphan metadata files
  Future<int> cleanupOrphanMetadata();
}

class OfflineMusicLocalDataSourceImpl implements OfflineMusicLocalDataSource {
  OfflineMusicLocalDataSourceImpl(this._apiService);

  final ApiService _apiService;

  @override
  Future<List<OfflineSongModel>> fetchAllOfflineSongs() async {
    try {
      developer.log(
        'fetchAllOfflineSongs() started',
        name: 'OfflineMusicDataSource',
      );

      final metadataFiles = await OfflineMusicFileManager.getAllMetadataFiles();

      developer.log(
        'Metadata files discovered: ${metadataFiles.length}',
        name: 'OfflineMusicDataSource',
      );

      if (metadataFiles.isEmpty) {
        developer.log(
          'No metadata files found, returning empty list',
          name: 'OfflineMusicDataSource',
        );
        return [];
      }

      final offlineSongs = <OfflineSongModel>[];

      for (final file in metadataFiles) {
        try {
          developer.log(
            'Processing metadata file: ${file.path}',
            name: 'OfflineMusicDataSource',
          );

          final jsonContent = await file.readAsString();
          final song = OfflineSongModel.fromJsonString(jsonContent);

          developer.log(
            'Parsed offline song: ${song.id} | ${song.title}',
            name: 'OfflineMusicDataSource',
          );

          // Verify audio file exists
          final audioExists = await OfflineMusicFileManager.audioFileExists(
            song.id,
          );

          developer.log(
            'Audio file exists for ${song.id}: $audioExists',
            name: 'OfflineMusicDataSource',
          );

          if (audioExists) {
            offlineSongs.add(song);
          } else {
            // Delete orphan metadata if audio doesn't exist
            developer.log(
              'Deleting orphan metadata for song ${song.id}',
              name: 'OfflineMusicDataSource',
            );
            await file.delete();
          }
        } catch (e) {
          developer.log(
            'Failed to parse metadata file ${file.path}: $e',
            name: 'OfflineMusicDataSource',
            error: e,
          );
          print('❌ Error parsing metadata: ${file.path}, Error: $e');
        }
      }

      developer.log(
        'Offline songs fetched: ${offlineSongs.length}',
        name: 'OfflineMusicDataSource',
      );

      return offlineSongs;
    } catch (e) {
      developer.log(
        'fetchAllOfflineSongs() failed: $e',
        name: 'OfflineMusicDataSource',
        error: e,
      );
      print('❌ Failed to fetch offline songs: $e');
      return [];
    }
  }

  @override
  Future<bool> deleteOfflineSong(OfflineSongModel song) async {
    try {
      developer.log(
        'deleteOfflineSong() called for ${song.id}',
        name: 'OfflineMusicDataSource',
      );

      // Delete audio file
      await OfflineMusicFileManager.deleteAudioFile(song.id);

      // Delete metadata file
      await OfflineMusicFileManager.deleteMetadataFile(song.id);

      print('✅ Deleted offline song: ${song.title}');
      return true;
    } catch (e) {
      developer.log(
        'deleteOfflineSong() failed for ${song.id}: $e',
        name: 'OfflineMusicDataSource',
        error: e,
      );
      print('❌ Failed to delete offline song: $e');
      return false;
    }
  }

  @override
  Future<bool> deleteAllOfflineSongs() async {
    try {
      developer.log(
        'deleteAllOfflineSongs() called',
        name: 'OfflineMusicDataSource',
      );

      return await OfflineMusicFileManager.deleteAllOfflineSongs();
    } catch (e) {
      developer.log(
        'deleteAllOfflineSongs() failed: $e',
        name: 'OfflineMusicDataSource',
        error: e,
      );
      print('❌ Failed to delete all offline songs: $e');
      return false;
    }
  }

  @override
  Future<double> getTotalStorageUsed() async {
    try {
      developer.log(
        'getTotalStorageUsed() called',
        name: 'OfflineMusicDataSource',
      );

      return await OfflineMusicFileManager.getTotalStorageUsed();
    } catch (e) {
      developer.log(
        'getTotalStorageUsed() failed: $e',
        name: 'OfflineMusicDataSource',
        error: e,
      );
      print('❌ Failed to get storage info: $e');
      return 0;
    }
  }

  @override
  Future<bool> isSongDownloaded(String songId) async {
    try {
      final exists = await OfflineMusicFileManager.audioFileExists(songId);
      developer.log(
        'isSongDownloaded($songId) => $exists',
        name: 'OfflineMusicDataSource',
      );
      return exists;
    } catch (e) {
      developer.log(
        'isSongDownloaded($songId) failed: $e',
        name: 'OfflineMusicDataSource',
        error: e,
      );
      return false;
    }
  }

  @override
  Future<OfflineSongModel> downloadOfflineSong(
    DownloadOfflineSongParams params,
  ) async {
    try {
      developer.log(
        'downloadOfflineSong() started for ${params.title}',
        name: 'OfflineMusicDataSource',
      );

      final normalizedSourceUrl = params.sourceUrl.trim();
      final fileId = sha1
          .convert(
            utf8.encode(normalizedSourceUrl),
          )
          .toString();

      developer.log(
        'Generated offline file id: $fileId',
        name: 'OfflineMusicDataSource',
      );

      final alreadyDownloaded = await OfflineMusicFileManager.audioFileExists(
        fileId,
      );
      if (alreadyDownloaded) {
        developer.log(
          'Song already downloaded, reading existing metadata: $fileId',
          name: 'OfflineMusicDataSource',
        );

        final existingJson = await OfflineMusicFileManager.readMetadataFile(
          fileId,
        );
        if (existingJson != null && existingJson.isNotEmpty) {
          return OfflineSongModel.fromJsonString(existingJson);
        }
      }

      final result = await _apiService.get<Response<dynamic>>(
        normalizedSourceUrl,
        options: Options(responseType: ResponseType.bytes),
      );

      final response = result.fold((failure) => null, (res) => res);
      if (response == null) {
        throw Exception('Download failed');
      }
      developer.log(
        'HTTP download status: ${response.statusCode} | bytes=${response.data?.length ?? 0}',
        name: 'OfflineMusicDataSource',
      );

      if (response.statusCode == null ||
          response.statusCode! < 200 ||
          response.statusCode! >= 300) {
        throw Exception('Download failed with status ${response.statusCode}');
      }

      final dynamic rawData = response.data;
      final List<int> bytes = rawData is List<int>
          ? rawData
          : (rawData is List ? rawData.cast<int>() : <int>[]);

      final audioFile = await OfflineMusicFileManager.saveAudioFile(fileId, bytes);

      if (audioFile == null) {
        throw Exception('Audio file save returned null');
      }

      final int _bytesLen = bytes.length;
      final fileSize = '${(_bytesLen / (1024 * 1024)).toStringAsFixed(1)} MB';

      final song = OfflineSongModel(
        id: fileId,
        title: params.title,
        artist: params.artist,
        album: params.album,
        albumArtUrl: params.albumArtUrl,
        duration: params.duration,
        filePath: audioFile.path,
        fileSize: fileSize,
        dateAdded: DateTime.now(),
        isDuplicate: false,
      );

      final saved = await OfflineMusicFileManager.saveMetadataFile(
        fileId,
        song.toJsonString(),
      );

      if (!saved) {
        throw Exception('Metadata file save failed');
      }

      developer.log(
        'downloadOfflineSong() completed for ${params.title}',
        name: 'OfflineMusicDataSource',
      );

      return song;
    } catch (e) {
      developer.log(
        'downloadOfflineSong() failed for ${params.title}: $e',
        name: 'OfflineMusicDataSource',
        error: e,
      );
      rethrow;
    }
  }

  @override
  Future<ImportOfflineSongsResult> importOfflineSongs(
    ImportOfflineSongsParams params,
  ) async {
    try {
      developer.log(
        'importOfflineSongs() started with ${params.sourcePaths.length} source path(s)',
        name: 'OfflineMusicDataSource',
      );

      final importedSongs = <OfflineSongModel>[];
      final alreadyImportedSongs = <OfflineSongModel>[];
      final skippedPaths = <String>[];

      for (final sourcePath in params.sourcePaths) {
        try {
          final sourceFile = File(sourcePath);

          if (!await sourceFile.exists()) {
            developer.log(
              'Skipped missing source file: $sourcePath',
              name: 'OfflineMusicDataSource',
            );
            skippedPaths.add(sourcePath);
            continue;
          }

          final sourceBytes = await sourceFile.length();
          final fileId = sha1
              .convert(
                utf8.encode('$sourcePath|$sourceBytes'),
              )
              .toString();

          developer.log(
            'Importing device audio -> id=$fileId | source=$sourcePath',
            name: 'OfflineMusicDataSource',
          );

          final alreadyImported = await OfflineMusicFileManager.audioFileExists(
            fileId,
          );
          if (alreadyImported) {
            final existingJson = await OfflineMusicFileManager.readMetadataFile(
              fileId,
            );
            if (existingJson != null && existingJson.isNotEmpty) {
              final existingSongModel = OfflineSongModel.fromJsonString(
                existingJson,
              );
              final existingSong = OfflineSongModel(
                id: existingSongModel.id,
                title: existingSongModel.title,
                artist: existingSongModel.artist,
                album: existingSongModel.album,
                albumArtUrl: existingSongModel.albumArtUrl,
                duration: existingSongModel.duration,
                filePath: existingSongModel.filePath,
                fileSize: existingSongModel.fileSize,
                dateAdded: existingSongModel.dateAdded,
                isDuplicate: true,
              );
              alreadyImportedSongs.add(existingSong);
              continue;
            }
          }

          final destinationPath =
              await OfflineMusicFileManager.getAudioFilePath(fileId);
          final destinationFile = await sourceFile.copy(destinationPath);

          final title = p.basenameWithoutExtension(sourcePath).trim().isEmpty
              ? 'Unknown Title'
              : p.basenameWithoutExtension(sourcePath).trim();

          final fileSize =
              '${(await destinationFile.length() / (1024 * 1024)).toStringAsFixed(1)} MB';

          final importedSong = OfflineSongModel(
            id: fileId,
            title: title,
            artist: 'Unknown Artist',
            album: 'Device Audio',
            albumArtUrl: '',
            duration: Duration.zero,
            filePath: destinationFile.path,
            fileSize: fileSize,
            dateAdded: DateTime.now(),
            isDuplicate: false,
          );

          final saved = await OfflineMusicFileManager.saveMetadataFile(
            fileId,
            importedSong.toJsonString(),
          );

          if (!saved) {
            throw Exception('Failed to save metadata for $sourcePath');
          }

          importedSongs.add(importedSong);

          developer.log(
            'Imported successfully: ${importedSong.title}',
            name: 'OfflineMusicDataSource',
          );
        } catch (e) {
          developer.log(
            'Failed to import source audio $sourcePath: $e',
            name: 'OfflineMusicDataSource',
            error: e,
          );
        }
      }

      developer.log(
        'importOfflineSongs() completed with imported=${importedSongs.length}, alreadyImported=${alreadyImportedSongs.length}, skipped=${skippedPaths.length + alreadyImportedSongs.length}',
        name: 'OfflineMusicDataSource',
      );

      return ImportOfflineSongsResult(
        importedSongs: importedSongs,
        alreadyImportedSongs: alreadyImportedSongs,
        skippedPaths: skippedPaths,
      );
    } catch (e) {
      developer.log(
        'importOfflineSongs() failed: $e',
        name: 'OfflineMusicDataSource',
        error: e,
      );
      rethrow;
    }
  }

  @override
  Future<int> cleanupOrphanMetadata() async {
    try {
      developer.log(
        'cleanupOrphanMetadata() started',
        name: 'OfflineMusicDataSource',
      );

      final deletedCount =
          await OfflineMusicFileManager.cleanupOrphanMetadata();

      developer.log(
        'cleanupOrphanMetadata() removed $deletedCount file(s)',
        name: 'OfflineMusicDataSource',
      );

      return deletedCount;
    } catch (e) {
      developer.log(
        'cleanupOrphanMetadata() failed: $e',
        name: 'OfflineMusicDataSource',
        error: e,
      );
      rethrow;
    }
  }
}
