import 'package:music_beats/feature/music_player/data/services/audio_player_service.dart';
import 'package:music_beats/feature/music_player/domain/models/player_state_model.dart';
import 'package:music_beats/feature/music_player/domain/models/song_model.dart';
import 'package:music_beats/feature/music_player/presentation/providers/audio_service_provider.dart';
import 'package:riverpod/riverpod.dart';

const MusicPlayerState initialPlayerState = MusicPlayerState(
  playbackState: PlaybackState.idle,
  currentSong: null,
  playlist: [],
  currentIndex: 0,
  currentPosition: Duration.zero,
  totalDuration: Duration.zero,
  isShuffled: false,
  repeatMode: PlayerRepeatMode.all,
  volume: 0.8,
  playbackSpeed: 1,
  isFavorite: false,
  errorMessage: null,
  showLyrics: false,
  showQueue: false,
);

///! Music Player Notifier with Audio Playback Integration
class MusicPlayerNotifier extends Notifier<MusicPlayerState> {
  late AudioPlayerService _audioPlayerService;

  @override
  MusicPlayerState build() {
    _audioPlayerService = ref.read(audioPlayerServiceProvider);
    return initialPlayerState;
  }

  ///! Load and play a song
  Future<void> loadAndPlaySong(MusicPlayerSongModel song) async {
    try {
      // Update state with loading
      state = state.copyWith(errorMessage: null);

      // Load the song into audio player
      await _audioPlayerService.loadSong(song);

      // Set current playback speed
      await _audioPlayerService.setSpeed(state.playbackSpeed);

      // Set current volume
      await _audioPlayerService.setVolume(state.volume);

      // Play the audio
      await _audioPlayerService.play();

      // Update state
      state = state.copyWith(playbackState: PlaybackState.playing);
    } catch (e) {
      state = state.copyWith(
        errorMessage: 'Failed to load song: $e',
        playbackState: PlaybackState.stopped,
      );
    }
  }

  ///! Play music
  Future<void> play() async {
    try {
      if (state.currentSong != null) {
        // If nothing is loaded, load the current song
        if (!_audioPlayerService.isPlaying &&
            _audioPlayerService.currentPosition == Duration.zero) {
          await loadAndPlaySong(state.currentSong!);
        } else {
          await _audioPlayerService.play();
          state = state.copyWith(playbackState: PlaybackState.playing);
        }
      }
    } catch (e) {
      state = state.copyWith(errorMessage: 'Failed to play: $e');
    }
  }

  ///! Pause music
  Future<void> pause() async {
    try {
      await _audioPlayerService.pause();
      state = state.copyWith(playbackState: PlaybackState.paused);
    } catch (e) {
      state = state.copyWith(errorMessage: 'Failed to pause: $e');
    }
  }

  ///! Stop music
  Future<void> stop() async {
    try {
      await _audioPlayerService.stop();
      state = state.copyWith(
        playbackState: PlaybackState.stopped,
        currentPosition: Duration.zero,
      );
    } catch (e) {
      state = state.copyWith(errorMessage: 'Failed to stop: $e');
    }
  }

  ///! Play next song
  Future<void> playNext() async {
    if (state.currentIndex < state.playlist.length - 1) {
      final nextIndex = state.currentIndex + 1;
      await _changeSongAndPlay(nextIndex);
    } else if (state.repeatMode == PlayerRepeatMode.all) {
      await _changeSongAndPlay(0);
    }
  }

  ///! Play previous song
  Future<void> playPrevious() async {
    if (state.currentIndex > 0) {
      await _changeSongAndPlay(state.currentIndex - 1);
    } else if (state.repeatMode == PlayerRepeatMode.all) {
      await _changeSongAndPlay(state.playlist.length - 1);
    }
  }

  ///! Change song and play it
  Future<void> _changeSongAndPlay(int newIndex) async {
    if (newIndex >= 0 && newIndex < state.playlist.length) {
      final song = state.playlist[newIndex];
      state = state.copyWith(
        currentSong: song,
        currentIndex: newIndex,
        currentPosition: Duration.zero,
        totalDuration: song.duration,
        isFavorite: song.isFavorite,
      );
      // Load and play the new song
      await loadAndPlaySong(song);
    }
  }

  ///! Initialize player with a playlist and current song
  ///! Used when navigating from home screen with track selection
  Future<void> initializeWithPlaylist(
    List<MusicPlayerSongModel> playlist,
    MusicPlayerSongModel currentSong,
  ) async {
    if (playlist.isEmpty) return;

    final currentIndex = playlist.indexWhere(
      (song) => song.id == currentSong.id,
    );
    final index = currentIndex >= 0 ? currentIndex : 0;

    state = MusicPlayerState(
      playbackState: PlaybackState.playing,
      currentSong: playlist[index],
      playlist: playlist,
      currentIndex: index,
      currentPosition: Duration.zero,
      totalDuration: playlist[index].duration,
      isShuffled: state.isShuffled,
      repeatMode: state.repeatMode,
      volume: state.volume,
      playbackSpeed: state.playbackSpeed,
      isFavorite: playlist[index].isFavorite,
      errorMessage: null,
      showLyrics: state.showLyrics,
      showQueue: state.showQueue,
    );

    // Load and play the selected song
    await loadAndPlaySong(playlist[index]);
  }

  /// Update current position
  void updatePosition(Duration position) {
    state = state.copyWith(currentPosition: position);
  }

  /// Seek to position
  Future<void> seek(Duration position) async {
    try {
      if (position <= state.totalDuration) {
        await _audioPlayerService.seek(position);
        state = state.copyWith(currentPosition: position);
      }
    } catch (e) {
      state = state.copyWith(errorMessage: 'Failed to seek: $e');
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
  Future<void> setVolume(double volume) async {
    try {
      final clampedVolume = volume.clamp(0.0, 1.0);
      await _audioPlayerService.setVolume(clampedVolume);
      state = state.copyWith(volume: clampedVolume);
    } catch (e) {
      state = state.copyWith(errorMessage: 'Failed to set volume: $e');
    }
  }

  /// Set playback speed
  Future<void> setPlaybackSpeed(double speed) async {
    try {
      final clampedSpeed = speed.clamp(0.5, 2.0);
      await _audioPlayerService.setSpeed(clampedSpeed);
      state = state.copyWith(playbackSpeed: clampedSpeed);
    } catch (e) {
      state = state.copyWith(errorMessage: 'Failed to set speed: $e');
    }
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
  void addToPlaylist(MusicPlayerSongModel song) {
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

  /// Jump to song in playlist and play it
  Future<void> jumpToSong(int index) async {
    if (index >= 0 && index < state.playlist.length) {
      await _changeSongAndPlay(index);
    }
  }
}

///! Riverpod Provider
final musicPlayerProvider =
    NotifierProvider<MusicPlayerNotifier, MusicPlayerState>(() {
      return MusicPlayerNotifier();
    });

/// Provider to get current song
/// Returns: MusicPlayerSongModel from lib/feature/music_player/domain/models/
final currentSongProvider = Provider<MusicPlayerSongModel?>((ref) {
  return ref.watch(musicPlayerProvider).currentSong;
});

/// Provider to get playlist
/// Returns: List<MusicPlayerSongModel> from lib/feature/music_player/domain/models/
final playlistProvider = Provider<List<MusicPlayerSongModel>>((ref) {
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
