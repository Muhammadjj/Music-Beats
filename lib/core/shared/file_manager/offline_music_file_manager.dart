import 'dart:developer' as developer;
import 'dart:io';

import 'package:path_provider/path_provider.dart';

/// Handles all file system operations for offline music downloads
class OfflineMusicFileManager {
  /// Get the offline music download directory
  /// Creates the directory if it doesn't exist
  static Future<Directory> getOfflineMusicDirectory() async {
    try {
      final appDocDir = await getApplicationDocumentsDirectory();
      final musicDir = Directory('${appDocDir.path}/music_beats/downloads');

      developer.log(
        'Resolved offline music directory: ${musicDir.path}',
        name: 'OfflineMusicFileManager',
      );

      // Create directory if doesn't exist
      if (!await musicDir.exists()) {
        developer.log(
          'Offline music directory missing, creating it',
          name: 'OfflineMusicFileManager',
        );
        await musicDir.create(
          recursive: true,
        );
      }

      return musicDir;
    } catch (e) {
      throw Exception('Failed to get offline music directory: $e');
    }
  }

  /// Get the metadata directory for offline songs
  static Future<Directory> getMetadataDirectory() async {
    try {
      final musicDir = await getOfflineMusicDirectory();
      final metadataDir = Directory('${musicDir.path}/metadata');

      developer.log(
        'Resolved metadata directory: ${metadataDir.path}',
        name: 'OfflineMusicFileManager',
      );

      // Create directory if doesn't exist
      if (!await metadataDir.exists()) {
        developer.log(
          'Metadata directory missing, creating it',
          name: 'OfflineMusicFileManager',
        );
        await metadataDir.create(recursive: true);
      }

      return metadataDir;
    } catch (e) {
      throw Exception('Failed to get metadata directory: $e');
    }
  }

  /// Get the full path for an audio file
  static Future<String> getAudioFilePath(String fileId) async {
    final musicDir = await getOfflineMusicDirectory();
    return '${musicDir.path}/$fileId.mp3';
  }

  /// Get the full path for a metadata file
  static Future<String> getMetadataFilePath(String fileId) async {
    final metadataDir = await getMetadataDirectory();
    return '${metadataDir.path}/$fileId.json';
  }

  /// Save audio file from bytes
  static Future<File?> saveAudioFile(
    String fileId,
    List<int> bytes,
  ) async {
    try {
      final filePath = await getAudioFilePath(fileId);
      final file = File(filePath);

      developer.log(
        'Saving audio file to: $filePath',
        name: 'OfflineMusicFileManager',
      );

      await file.writeAsBytes(bytes);
      return file;
    } catch (e) {
      print('❌ Failed to save audio file: $e');
      return null;
    }
  }

  /// Save metadata JSON file
  static Future<bool> saveMetadataFile(
    String fileId,
    String jsonContent,
  ) async {
    try {
      final filePath = await getMetadataFilePath(fileId);
      final file = File(filePath);

      developer.log(
        'Saving metadata file to: $filePath',
        name: 'OfflineMusicFileManager',
      );

      await file.writeAsString(jsonContent);
      return true;
    } catch (e) {
      print('❌ Failed to save metadata file: $e');
      return false;
    }
  }

  /// Read metadata JSON file
  static Future<String?> readMetadataFile(String fileId) async {
    try {
      final filePath = await getMetadataFilePath(fileId);
      final file = File(filePath);

      developer.log(
        'Reading metadata file from: $filePath',
        name: 'OfflineMusicFileManager',
      );

      if (await file.exists()) {
        return await file.readAsString();
      }
      return null;
    } catch (e) {
      print('❌ Failed to read metadata file: $e');
      return null;
    }
  }

  /// Get all metadata files
  static Future<List<File>> getAllMetadataFiles() async {
    try {
      final metadataDir = await getMetadataDirectory();

      if (!await metadataDir.exists()) {
        return [];
      }

      final metadataFiles = metadataDir
          .listSync()
          .where((item) => item is File && item.path.endsWith('.json'))
          .cast<File>()
          .toList();

      developer.log(
        'Found ${metadataFiles.length} metadata file(s)',
        name: 'OfflineMusicFileManager',
      );

      return metadataFiles;
    } catch (e) {
      developer.log(
        'Failed to get metadata files: $e',
        name: 'OfflineMusicFileManager',
        error: e,
      );
      developer.log('❌ Failed to get metadata files: $e');
      return [];
    }
  }

  /// Delete audio file
  static Future<bool> deleteAudioFile(String fileId) async {
    try {
      final filePath = await getAudioFilePath(fileId);
      final file = File(filePath);

      developer.log(
        'Deleting audio file: $filePath',
        name: 'OfflineMusicFileManager',
      );

      if (await file.exists()) {
        await file.delete();
      }
      return true;
    } catch (e) {
      print('❌ Failed to delete audio file: $e');
      return false;
    }
  }

  /// Delete metadata file
  static Future<bool> deleteMetadataFile(String fileId) async {
    try {
      final filePath = await getMetadataFilePath(fileId);
      final file = File(filePath);

      developer.log(
        'Deleting metadata file: $filePath',
        name: 'OfflineMusicFileManager',
      );

      if (await file.exists()) {
        await file.delete();
      }
      return true;
    } catch (e) {
      print('❌ Failed to delete metadata file: $e');
      return false;
    }
  }

  /// Check if audio file exists
  static Future<bool> audioFileExists(String fileId) async {
    try {
      final filePath = await getAudioFilePath(fileId);
      final exists = await File(filePath).exists();

      developer.log(
        'Audio file exists check for $fileId => $exists ($filePath)',
        name: 'OfflineMusicFileManager',
      );

      return exists;
    } catch (e) {
      developer.log(
        'Audio file exists check failed for $fileId: $e',
        name: 'OfflineMusicFileManager',
        error: e,
      );
      return false;
    }
  }

  /// Get file size in MB
  static Future<double> getFileSizeInMB(String fileId) async {
    try {
      final filePath = await getAudioFilePath(fileId);
      final file = File(filePath);

      if (await file.exists()) {
        final bytes = await file.length();
        return bytes / (1024 * 1024); // Convert to MB
      }
      return 0;
    } catch (e) {
      return 0;
    }
  }

  /// Get total storage used by all offline songs (in MB)
  static Future<double> getTotalStorageUsed() async {
    try {
      final metadataFiles = await getAllMetadataFiles();
      double totalSize = 0;

      developer.log(
        'Calculating total storage from ${metadataFiles.length} metadata file(s)',
        name: 'OfflineMusicFileManager',
      );

      for (final file in metadataFiles) {
        final fileName = file.path.split('/').last.replaceAll('.json', '');
        final size = await getFileSizeInMB(fileName);
        totalSize += size;
      }

      return totalSize;
    } catch (e) {
      developer.log(
        'Failed to calculate total storage: $e',
        name: 'OfflineMusicFileManager',
        error: e,
      );
      print('❌ Failed to calculate total storage: $e');
      return 0;
    }
  }

  /// Delete all offline songs
  static Future<bool> deleteAllOfflineSongs() async {
    try {
      final musicDir = await getOfflineMusicDirectory();

      developer.log(
        'Deleting all offline songs under: ${musicDir.path}',
        name: 'OfflineMusicFileManager',
      );

      if (await musicDir.exists()) {
        await musicDir.delete(recursive: true);
      }

      return true;
    } catch (e) {
      print('❌ Failed to delete all offline songs: $e');
      return false;
    }
  }

  /// Cleanup orphan metadata files (when audio file doesn't exist)
  static Future<int> cleanupOrphanMetadata() async {
    try {
      final metadataFiles = await getAllMetadataFiles();
      int deletedCount = 0;

      for (final file in metadataFiles) {
        final fileId = file.path.split('/').last.replaceAll('.json', '');
        final audioExists = await audioFileExists(fileId);

        if (!audioExists) {
          await deleteMetadataFile(fileId);
          deletedCount++;
        }
      }

      if (deletedCount > 0) {
        print('✅ Cleaned up $deletedCount orphan metadata files');
      }

      return deletedCount;
    } catch (e) {
      print('❌ Cleanup error: $e');
      return 0;
    }
  }
}
