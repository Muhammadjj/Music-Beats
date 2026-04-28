import 'package:equatable/equatable.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/library_music/domain/entities/favorite_song_entity.dart';

/// State model for library/favorites management
/// Follows immutable pattern with Equatable
class LibraryState extends Equatable {
  const LibraryState({
    required this.favorites,
    required this.isLoading,
    required this.error,
    required this.selectedTabIndex,
  });

  /// Initial state (empty favorites, not loading)
  factory LibraryState.initial() {
    return const LibraryState(
      favorites: [],
      isLoading: false,
      error: null,
      selectedTabIndex: 0,
    );
  }

  /// Loading state
  factory LibraryState.loading() {
    return const LibraryState(
      favorites: [],
      isLoading: true,
      error: null,
      selectedTabIndex: 0,
    );
  }

  /// Error state
  factory LibraryState.error(String message) {
    return LibraryState(
      favorites: const [],
      isLoading: false,
      error: message,
      selectedTabIndex: 0,
    );
  }

  /// List of favorited songs
  final List<FavoriteSongEntity> favorites;

  /// Loading state (for async operations like fetching favorites)
  final bool isLoading;

  /// Error message (null if no error)
  final String? error;

  /// Currently active tab (0: Favorites, 1: Playlists, 2: Downloaded)
  final int selectedTabIndex;

  /// Copy with - for creating modified states
  LibraryState copyWith({
    List<FavoriteSongEntity>? favorites,
    bool? isLoading,
    String? error,
    int? selectedTabIndex,
  }) {
    return LibraryState(
      favorites: favorites ?? this.favorites,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
      selectedTabIndex: selectedTabIndex ?? this.selectedTabIndex,
    );
  }

  @override
  List<Object?> get props => [favorites, isLoading, error, selectedTabIndex];

  /// Get favorites count
  int get favoritesCount => favorites.length;

  /// Check if specific song is favorited
  bool isFavorited(String songId) {
    return favorites.any((fav) => fav.songId == songId);
  }
}
