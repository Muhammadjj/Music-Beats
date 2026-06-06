import 'dart:developer';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/library_music/domain/entities/favorite_song_entity.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/library_music/domain/providers/library_domain_providers.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/library_music/domain/usecases/library_usecases.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/library_music/presentation/providers/library_state.dart';

//! Similar to OfflineMusicNotifier pattern
class LibraryNotifier extends Notifier<LibraryState> {
  late GetFavoritesUseCase _getFavoritesUseCase;
  late AddFavoriteUseCase _addFavoriteUseCase;
  late RemoveFavoriteUseCase _removeFavoriteUseCase;
  late IsSongFavoritedUseCase _isSongFavoritedUseCase;
  late ClearFavoritesUseCase _clearFavoritesUseCase;

  @override
  LibraryState build() {
    //! Get usecases from domain providers
    _getFavoritesUseCase = ref.watch(getFavoritesUseCaseProvider);
    _addFavoriteUseCase = ref.watch(addFavoriteUseCaseProvider);
    _removeFavoriteUseCase = ref.watch(removeFavoriteUseCaseProvider);
    _isSongFavoritedUseCase = ref.watch(isSongFavoritedUseCaseProvider);
    _clearFavoritesUseCase = ref.watch(clearFavoritesUseCaseProvider);

    // Initialize with "not loading" state
    return LibraryState.initial();
  }

  //! Updates state with loaded data or error
  Future<void> fetchFavorites() async {
    state = state.copyWith(isLoading: true, error: null);

    final result = await _getFavoritesUseCase.call();

    result.fold(
      (failure) {
        log(
          'Failed to fetch favorites: ${failure.message}',
          name: 'LibraryNotifier',
        );
        state = state.copyWith(
          isLoading: false,
          error: failure.message,
        );
      },
      (favorites) {
        log('Fetched ${favorites.length} favorites', name: 'LibraryNotifier');
        state = state.copyWith(
          favorites: favorites,
          isLoading: false,
          error: null,
        );
      },
    );
  }

  //! [entity] - FavoriteSongEntity to save
  Future<void> addFavorite(FavoriteSongEntity entity) async {
    final normalizedEntityUrl = (entity.songUrl ?? '').trim().toLowerCase();
    final normalizedEntityTitle = entity.songTitle.trim().toLowerCase();
    final normalizedEntityArtist = entity.artistName.trim().toLowerCase();

    final alreadyExists = state.favorites.any((fav) {
      final normalizedFavUrl = (fav.songUrl ?? '').trim().toLowerCase();
      final sameSongId = fav.songId == entity.songId;
      final sameSongUrl =
          normalizedEntityUrl.isNotEmpty &&
          normalizedFavUrl == normalizedEntityUrl;
      final sameTitleArtist =
          fav.songTitle.trim().toLowerCase() == normalizedEntityTitle &&
          fav.artistName.trim().toLowerCase() == normalizedEntityArtist;
      return sameSongId || sameSongUrl || sameTitleArtist;
    });

    if (alreadyExists) {
      log(
        'ℹFavorite already exists: ${entity.songTitle}',
        name: 'LibraryNotifier',
      );
      return;
    }

    // Optimistic update: add to local state immediately
    final updatedFavorites = [...state.favorites, entity];
    state = state.copyWith(favorites: updatedFavorites);

    // Then persist to database
    final result = await _addFavoriteUseCase.call(entity);

    result.fold(
      // Left: Failure - revert state
      (failure) {
        log(
          'Failed to add favorite: ${failure.message}',
          name: 'LibraryNotifier',
        );
        state = state.copyWith(
          favorites: state.favorites
              .where((fav) => fav.songId != entity.songId)
              .toList(),
          error: failure.message,
        );
      },
      // Right: Success
      (success) {
        log('Added favorite: ${entity.songTitle}', name: 'LibraryNotifier');
        // State already updated optimistically
      },
    );
  }

  //! Remove a song from favorites
  Future<void> removeFavorite(String songId) async {
    // Optimistic update: remove from local state immediately
    final updatedFavorites = state.favorites
        .where((fav) => fav.songId != songId)
        .toList();
    state = state.copyWith(favorites: updatedFavorites);

    // Then persist to database
    final result = await _removeFavoriteUseCase.call(songId);

    result.fold(
      (failure) {
        log(
          'Failed to remove favorite: ${failure.message}',
          name: 'LibraryNotifier',
        );
        fetchFavorites(); // Refetch to restore state
      },
      (success) {
        log('Removed favorite: $songId', name: 'LibraryNotifier');
        // State already updated optimistically
      },
    );
  }

  //! Toggle favorite status for a song
  Future<void> toggleFavorite(FavoriteSongEntity entity) async {
    if (state.isFavorited(entity.songId)) {
      await removeFavorite(entity.songId);
    } else {
      await addFavorite(entity);
    }
  }

  //! Change active tab
  //! [index] - Tab index to switch to (0: Favorites, 1: Playlists, 2: Downloaded)
  void changeTab(int index) {
    state = state.copyWith(selectedTabIndex: index);
    log('📑 Changed to tab $index', name: 'LibraryNotifier');
  }

  //! Clear all favorites
  Future<void> clearAllFavorites() async {
    final result = await _clearFavoritesUseCase.call();

    result.fold(
      (failure) {
        log(
          'Failed to clear favorites: ${failure.message}',
          name: 'LibraryNotifier',
        );
        state = state.copyWith(error: failure.message);
      },
      (success) {
        log('Cleared all favorites', name: 'LibraryNotifier');
        state = state.copyWith(favorites: []);
      },
    );
  }

  //! Check if song is favorited (returns Future for widget usage)
  Future<bool> isFavoritedAsync(String songId) async {
    final result = await _isSongFavoritedUseCase.call(songId);

    return result.fold(
      (failure) {
        log(
          'Failed to check favorite: ${failure.message}',
          name: 'LibraryNotifier',
        );
        return false;
      },
      (isFavorited) => isFavorited,
    );
  }
}
