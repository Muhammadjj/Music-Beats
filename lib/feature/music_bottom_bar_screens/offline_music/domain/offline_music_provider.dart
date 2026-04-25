//! ==================== REPOSITORIES ====================
import 'dart:developer' as developer;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/offline_music/data/datasources/offline_music_local_data_source.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/offline_music/data/repositories/offline_music_repository_impl.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/offline_music/domain/repositories/offline_music_repository.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/offline_music/domain/usecases/delete_all_offline_songs_usecase.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/offline_music/domain/usecases/delete_offline_song_usecase.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/offline_music/domain/usecases/download_offline_song_usecase.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/offline_music/domain/usecases/fetch_all_offline_songs_usecase.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/offline_music/domain/usecases/import_offline_songs_usecase.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/offline_music/domain/usecases/repair_offline_library_usecase.dart';

//! ==================== REPOSITORIES ====================
final offlineMusicRepositoryProvider = Provider<OfflineMusicRepository>((ref) {
  developer.log(
    'Providing OfflineMusicRepository',
    name: 'OfflineMusicProvider',
  );
  final localDataSource = OfflineMusicLocalDataSourceImpl();
  return OfflineMusicRepositoryImpl(localDataSource);
});

//! ==================== USE CASES ====================
final fetchAllOfflineSongsUseCaseProvider =
    Provider<FetchAllOfflineSongsUseCase>((ref) {
      final repository = ref.watch(offlineMusicRepositoryProvider);
      return FetchAllOfflineSongsUseCase(repository);
    });

final deleteOfflineSongUseCaseProvider = Provider<DeleteOfflineSongUseCase>((
  ref,
) {
  final repository = ref.watch(offlineMusicRepositoryProvider);
  return DeleteOfflineSongUseCase(repository);
});

final deleteAllOfflineSongsUseCaseProvider =
    Provider<DeleteAllOfflineSongsUseCase>((ref) {
      final repository = ref.watch(offlineMusicRepositoryProvider);
      return DeleteAllOfflineSongsUseCase(repository);
    });

final downloadOfflineSongUseCaseProvider = Provider<DownloadOfflineSongUseCase>(
  (ref) {
    final repository = ref.watch(offlineMusicRepositoryProvider);
    return DownloadOfflineSongUseCase(repository);
  },
);

final importOfflineSongsUseCaseProvider = Provider<ImportOfflineSongsUseCase>((
  ref,
) {
  final repository = ref.watch(offlineMusicRepositoryProvider);
  return ImportOfflineSongsUseCase(repository);
});

final repairOfflineLibraryUseCaseProvider =
    Provider<RepairOfflineLibraryUseCase>(
      (ref) {
        final repository = ref.watch(offlineMusicRepositoryProvider);
        return RepairOfflineLibraryUseCase(repository);
      },
    );
