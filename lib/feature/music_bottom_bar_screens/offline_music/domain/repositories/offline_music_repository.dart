import 'package:music_beats/core/utils/type_def.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/offline_music/domain/entities/offline_song_entity.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/offline_music/domain/usecases/download_offline_song_usecase.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/offline_music/domain/usecases/import_offline_songs_usecase.dart';

abstract class OfflineMusicRepository {
  /// Fetch all downloaded offline songs from device storage
  ResultFuture<List<OfflineSongEntity>> fetchAllOfflineSongs();

  /// Delete a specific offline song (both file and metadata)
  ResultFuture<bool> deleteOfflineSong(OfflineSongEntity song);

  /// Delete all offline songs
  ResultFuture<bool> deleteAllOfflineSongs();

  /// Get total storage size used by offline songs
  ResultFuture<double> getTotalStorageUsed();

  /// Check if a song is already downloaded
  ResultFuture<bool> isSongDownloaded(String songId);

  /// Download a song and save both audio and metadata locally
  ResultFuture<OfflineSongEntity> downloadOfflineSong(
    DownloadOfflineSongParams params,
  );

  /// Import selected device audio files into app storage
  ResultFuture<ImportOfflineSongsResult> importOfflineSongs(
    ImportOfflineSongsParams params,
  );

  /// Repair library by removing orphan metadata files
  ResultFuture<int> cleanupOrphanMetadata();
}
