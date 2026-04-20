import 'package:flutter_riverpod/legacy.dart';
import 'package:music_beats/feature/music_player/domain/models/music_player_song_model.dart';

//! Global state for playlist and player
class GlobalPlaylistState {
  GlobalPlaylistState({
    required this.songs,
    required this.currentIndex,
  });
  final List<MusicPlayerSongModel> songs;
  final int currentIndex;

  bool get isEmpty => songs.isEmpty;
  bool get isNotEmpty => songs.isNotEmpty;

  MusicPlayerSongModel? get currentSong =>
      currentIndex >= 0 && currentIndex < songs.length
      ? songs[currentIndex]
      : null;

  GlobalPlaylistState copyWith({
    List<MusicPlayerSongModel>? songs,
    int? currentIndex,
  }) {
    return GlobalPlaylistState(
      songs: songs ?? this.songs,
      currentIndex: currentIndex ?? this.currentIndex,
    );
  }
}

class GlobalPlaylistNotifier extends StateNotifier<GlobalPlaylistState> {
  GlobalPlaylistNotifier()
    : super(
        GlobalPlaylistState(
          songs: [],
          currentIndex: 0,
        ),
      );

  void setPlaylist(List<MusicPlayerSongModel> songs, int startIndex) {
    state = GlobalPlaylistState(
      songs: songs,
      currentIndex: startIndex,
    );
  }

  void updateIndex(int index) {
    state = state.copyWith(currentIndex: index);
  }

  void clear() {
    state = GlobalPlaylistState(
      songs: [],
      currentIndex: 0,
    );
  }
}

//! Riverpod Provider for global playlist state
final globalPlaylistProvider =
    StateNotifierProvider<GlobalPlaylistNotifier, GlobalPlaylistState>((ref) {
      return GlobalPlaylistNotifier();
    });
