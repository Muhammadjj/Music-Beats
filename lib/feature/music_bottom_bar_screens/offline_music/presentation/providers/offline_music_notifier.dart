import 'dart:developer' as developer;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/offline_music/domain/entities/offline_song_entity.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/offline_music/domain/offline_music_provider.dart';
import 'package:riverpod/src/providers/future_provider.dart';

//!STATE MODEL
class OfflineMusicState {
  const OfflineMusicState({
    required this.songs,
    required this.storage,
  });

  /// Initial loading state
  const OfflineMusicState.loading()
    : songs = const AsyncValue<List<OfflineSongEntity>>.loading(),
      storage = const AsyncValue<double>.loading();
  final AsyncValue<List<OfflineSongEntity>> songs;
  final AsyncValue<double> storage;

  /// Copy with method
  OfflineMusicState copyWith({
    AsyncValue<List<OfflineSongEntity>>? songs,
    AsyncValue<double>? storage,
  }) {
    return OfflineMusicState(
      songs: songs ?? this.songs,
      storage: storage ?? this.storage,
    );
  }
}

//! STATE NOTIFIER

/// Single StateNotifier for managing both songs and storage
class OfflineMusicNotifier extends StateNotifier<OfflineMusicState> {
  OfflineMusicNotifier(this.ref) : super(const OfflineMusicState.loading()) {
    _init();
  }

  final Ref ref;

  Future<void> _init() async {
    await refreshAll();
  }

  /// Fetch and update songs
  Future<void> fetchSongs() async {
    state = state.copyWith(
      songs: const AsyncValue<List<OfflineSongEntity>>.loading(),
    );

    final useCase = ref.read(fetchAllOfflineSongsUseCaseProvider);
    final result = await useCase.call();

    result.fold(
      (failure) {
        developer.log(
          'OfflineMusicNotifier fetchSongs error: ${failure.message}',
          name: 'OfflineMusicProvider',
        );
        state = state.copyWith(
          songs: AsyncValue<List<OfflineSongEntity>>.error(
            failure.message,
            StackTrace.current,
          ),
        );
      },
      (songs) {
        developer.log(
          'OfflineMusicNotifier fetched ${songs.length} song(s)',
          name: 'OfflineMusicProvider',
        );
        state = state.copyWith(
          songs: AsyncValue<List<OfflineSongEntity>>.data(songs),
        );
      },
    );
  }

  /// Fetch and update storage
  Future<void> fetchStorage() async {
    state = state.copyWith(
      storage: const AsyncValue<double>.loading(),
    );

    final repository = ref.read(offlineMusicRepositoryProvider);
    final result = await repository.getTotalStorageUsed();

    result.fold(
      (failure) {
        developer.log(
          'OfflineMusicNotifier fetchStorage error: ${failure.message}',
          name: 'OfflineMusicProvider',
        );
        state = state.copyWith(
          storage: AsyncValue<double>.error(
            failure.message,
            StackTrace.current,
          ),
        );
      },
      (size) {
        developer.log(
          'OfflineMusicNotifier storage: $size MB',
          name: 'OfflineMusicProvider',
        );
        state = state.copyWith(
          storage: AsyncValue<double>.data(size),
        );
      },
    );
  }

  /// Refresh both songs and storage
  Future<void> refreshAll() async {
    await Future.wait([
      fetchSongs(),
      fetchStorage(),
    ]);
  }
}

//! ==================== STATE PROVIDERS ====================

/// Single combined provider for offline music state
final offlineMusicProvider =
    StateNotifierProvider<OfflineMusicNotifier, OfflineMusicState>(
      OfflineMusicNotifier.new,
    );

/// Convenience provider for songs only
final offlineSongsProvider = Provider<AsyncValue<List<OfflineSongEntity>>>((
  ref,
) {
  final state = ref.watch(offlineMusicProvider);
  return state.songs;
});

/// Convenience provider for storage only
final totalStorageUsedProvider = Provider<AsyncValue<double>>((ref) {
  final state = ref.watch(offlineMusicProvider);
  return state.storage;
});

/// Download progress tracker
final downloadProgressProvider = StateProvider<Map<String, double>>((ref) {
  return <String, double>{};
});

/// Check if specific song is downloaded
final FutureProviderFamily<bool, String> isSongDownloadedProvider =
    FutureProvider.family<bool, String>((
      ref,
      songId,
    ) async {
      developer.log(
        'isSongDownloadedProvider started for $songId',
        name: 'OfflineMusicProvider',
      );

      final repository = ref.watch(offlineMusicRepositoryProvider);
      final result = await repository.isSongDownloaded(songId);

      return result.fold(
        (failure) {
          developer.log(
            'isSongDownloadedProvider failed for $songId: ${failure.message}',
            name: 'OfflineMusicProvider',
          );
          return false;
        },
        (isDownloaded) {
          developer.log(
            'isSongDownloadedProvider result for $songId: $isDownloaded',
            name: 'OfflineMusicProvider',
          );
          return isDownloaded;
        },
      );
    });
