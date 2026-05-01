import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/library_music/domain/entities/favorite_song_entity.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/library_music/presentation/providers/library_notifier.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/library_music/presentation/providers/library_state.dart';
import 'package:riverpod/src/providers/future_provider.dart';

/// ============================================================================
/// MAIN NOTIFIER PROVIDER
/// ============================================================================

/// Library state notifier provider
/// Manages all favorites state and operations
/// Usage: ref.watch(libraryProvider) for state
/// Usage: ref.read(libraryProvider.notifier).addFavorite(...) for mutations
final libraryProvider = NotifierProvider<LibraryNotifier, LibraryState>(
  LibraryNotifier.new,
);

/// ============================================================================
/// DERIVED PROVIDERS (FOR COMMON QUERIES)
/// ============================================================================

/// Get favorites count
/// Usage: ref.watch(favoritesCountProvider)
final favoritesCountProvider = Provider<int>((ref) {
  final state = ref.watch(libraryProvider);
  return state.favoritesCount;
});

/// Get all favorite songs
/// Usage: ref.watch(allFavoritesProvider)
final allFavoritesProvider = Provider<List<FavoriteSongEntity>>((ref) {
  final state = ref.watch(libraryProvider);
  return state.favorites;
});

/// Check if specific song is favorited
/// Usage: ref.watch(isSongFavoritedProvider('songId123'))
final FutureProviderFamily<bool, String> isSongFavoritedProvider =
    FutureProvider.family<bool, String>((
      ref,
      songId,
    ) async {
      final state = ref.watch(libraryProvider);
      // Return from local state first (optimistic)
      if (state.isFavorited(songId)) {
        return true;
      }
      // Then check database for accuracy
      return await ref.read(libraryProvider.notifier).isFavoritedAsync(songId);
    });

/// Get current loading state
/// Usage: ref.watch(libraryLoadingProvider)
final libraryLoadingProvider = Provider<bool>((ref) {
  final state = ref.watch(libraryProvider);
  return state.isLoading;
});

/// Get current error message
/// Usage: ref.watch(libraryErrorProvider)
final libraryErrorProvider = Provider<String?>((ref) {
  final state = ref.watch(libraryProvider);
  return state.error;
});

/// Get current active tab
/// Usage: ref.watch(selectedTabIndexProvider)
final selectedTabIndexProvider = Provider<int>((ref) {
  final state = ref.watch(libraryProvider);
  return state.selectedTabIndex;
});
