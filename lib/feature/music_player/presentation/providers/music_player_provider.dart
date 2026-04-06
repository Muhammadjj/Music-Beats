import 'package:music_beats/feature/music_player/domain/models/player_state_model.dart';
import 'package:music_beats/feature/music_player/domain/models/song_model.dart';
import 'package:riverpod/riverpod.dart';

// Sample songs for demonstration
final List<Song> sampleSongs = [
  Song(
    id: '1',
    title: 'Blinding Lights',
    artist: 'The Weeknd',
    album: 'After Hours',
    albumArtUrl:
        'https://images.unsplash.com/photo-1470225620780-dba8ba36b745?w=300&h=300&fit=crop',
    duration: const Duration(minutes: 3, seconds: 20),
    songUrl: 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3',
    dateAdded: DateTime.now(),
  ),
  Song(
    id: '2',
    title: 'Shape of You',
    artist: 'Ed Sheeran',
    album: '÷ (Divide)',
    albumArtUrl:
        'https://images.unsplash.com/photo-1493225457124-a3eb161ffa5f?w=300&h=300&fit=crop',
    duration: const Duration(minutes: 3, seconds: 53),
    songUrl: 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-2.mp3',
    dateAdded: DateTime.now(),
  ),
  Song(
    id: '3',
    title: 'Heat Waves',
    artist: 'Glass Animals',
    album: 'Dreamland',
    albumArtUrl:
        'https://images.unsplash.com/photo-1487180144351-b8472da7d491?w=300&h=300&fit=crop',
    duration: const Duration(minutes: 3, seconds: 58),
    songUrl: 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-3.mp3',
    dateAdded: DateTime.now(),
  ),
];

/// Initial player state
final MusicPlayerState initialPlayerState = MusicPlayerState(
  playbackState: PlaybackState.idle,
  currentSong: sampleSongs.isNotEmpty ? sampleSongs[0] : null,
  playlist: sampleSongs,
  currentIndex: 0,
  currentPosition: Duration.zero,
  totalDuration: sampleSongs.isNotEmpty
      ? sampleSongs[0].duration
      : Duration.zero,
  isShuffled: false,
  repeatMode: PlayerRepeatMode.all,
  volume: 0.8,
  playbackSpeed: 1.0,
  isFavorite: false,
  errorMessage: null,
  showMiniPlayer: true,
  showLyrics: false,
  showQueue: false,
);

/// Music Player Notifier
class MusicPlayerNotifier extends Notifier<MusicPlayerState> {
  @override
  MusicPlayerState build() {
    return initialPlayerState;
  }

  /// Play music
  void play() {
    state = state.copyWith(playbackState: PlaybackState.playing);
  }

  /// Pause music
  void pause() {
    state = state.copyWith(playbackState: PlaybackState.paused);
  }

  /// Stop music
  void stop() {
    state = state.copyWith(
      playbackState: PlaybackState.stopped,
      currentPosition: Duration.zero,
    );
  }

  /// Play next song
  void playNext() {
    if (state.currentIndex < state.playlist.length - 1) {
      final nextIndex = state.currentIndex + 1;
      _changeSong(nextIndex);
    } else if (state.repeatMode == PlayerRepeatMode.all) {
      _changeSong(0);
    }
  }

  /// Play previous song
  void playPrevious() {
    if (state.currentIndex > 0) {
      _changeSong(state.currentIndex - 1);
    } else if (state.repeatMode == PlayerRepeatMode.all) {
      _changeSong(state.playlist.length - 1);
    }
  }

  /// Change song internally
  void _changeSong(int newIndex) {
    if (newIndex >= 0 && newIndex < state.playlist.length) {
      final song = state.playlist[newIndex];
      state = state.copyWith(
        currentSong: song,
        currentIndex: newIndex,
        currentPosition: Duration.zero,
        totalDuration: song.duration,
        playbackState: PlaybackState.playing,
        isFavorite: song.isFavorite,
      );
    }
  }

  /// Update current position
  void updatePosition(Duration position) {
    state = state.copyWith(currentPosition: position);
  }

  /// Seek to position
  void seek(Duration position) {
    if (position <= state.totalDuration) {
      state = state.copyWith(currentPosition: position);
    }
  }

  /// Toggle shuffle
  void toggleShuffle() {
    state = state.copyWith(isShuffled: !state.isShuffled);
  }

  /// Change repeat mode
  void changeRepeatMode() {
    final newMode = switch (state.repeatMode) {
      PlayerRepeatMode.off => PlayerRepeatMode.one,
      PlayerRepeatMode.one => PlayerRepeatMode.all,
      PlayerRepeatMode.all => PlayerRepeatMode.off,
    };
    state = state.copyWith(repeatMode: newMode);
  }

  /// Toggle favorite
  void toggleFavorite() {
    if (state.currentSong != null) {
      final updatedSong = state.currentSong!.copyWith(
        isFavorite: !state.currentSong!.isFavorite,
      );
      state = state.copyWith(
        currentSong: updatedSong,
        isFavorite: updatedSong.isFavorite,
      );
    }
  }

  /// Set volume
  void setVolume(double volume) {
    state = state.copyWith(volume: volume.clamp(0, 1));
  }

  /// Set playback speed
  void setPlaybackSpeed(double speed) {
    state = state.copyWith(playbackSpeed: speed);
  }

  /// Toggle mini player visibility
  void toggleMiniPlayer() {
    state = state.copyWith(showMiniPlayer: !state.showMiniPlayer);
  }

  /// Toggle lyrics
  void toggleLyrics() {
    state = state.copyWith(showLyrics: !state.showLyrics);
  }

  /// Toggle queue
  void toggleQueue() {
    state = state.copyWith(showQueue: !state.showQueue);
  }

  /// Add song to playlist
  void addToPlaylist(Song song) {
    final updatedPlaylist = [...state.playlist, song];
    state = state.copyWith(playlist: updatedPlaylist);
  }

  /// Remove song from playlist
  void removeSongFromPlaylist(int index) {
    if (index >= 0 && index < state.playlist.length) {
      final updatedPlaylist = [...state.playlist];
      updatedPlaylist.removeAt(index);
      state = state.copyWith(playlist: updatedPlaylist);
    }
  }

  /// Jump to song in playlist
  void jumpToSong(int index) {
    _changeSong(index);
  }
}

///! Riverpod Provider
final musicPlayerProvider =
    NotifierProvider<MusicPlayerNotifier, MusicPlayerState>(() {
      return MusicPlayerNotifier();
    });

/// Provider to get current song
final currentSongProvider = Provider<Song?>((ref) {
  return ref.watch(musicPlayerProvider).currentSong;
});

/// Provider to get playlist
final playlistProvider = Provider<List<Song>>((ref) {
  return ref.watch(musicPlayerProvider).playlist;
});

/// Provider to get playback state
final playbackStateProvider = Provider<PlaybackState>((ref) {
  return ref.watch(musicPlayerProvider).playbackState;
});

/// Provider to get current position
final currentPositionProvider = Provider<Duration>((ref) {
  return ref.watch(musicPlayerProvider).currentPosition;
});

/// Provider to get progress percentage
final progressProvider = Provider<double>((ref) {
  final playerState = ref.watch(musicPlayerProvider);
  if (playerState.totalDuration.inMilliseconds == 0) return 0;
  return (playerState.currentPosition.inMilliseconds /
          playerState.totalDuration.inMilliseconds)
      .clamp(0, 1);
});
