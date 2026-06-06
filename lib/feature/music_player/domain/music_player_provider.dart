import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:music_beats/feature/music_player/domain/models/music_player_song_model.dart';
import 'package:music_beats/feature/music_player/domain/models/player_state_model.dart';
import 'package:music_beats/feature/music_player/presentation/providers/music_player_provider.dart';

//! Provider to get current song
final currentSongProvider = Provider<MusicPlayerSongModel?>((ref) {
  return ref.watch(musicPlayerProvider).currentSong;
});

//! Provider to get playlist
final playlistProvider = Provider<List<MusicPlayerSongModel>>((ref) {
  return ref.watch(musicPlayerProvider).playlist;
});

//! Provider to get playback state
final playbackStateProvider = Provider<PlaybackState>((ref) {
  return ref.watch(musicPlayerProvider).playbackState;
});

//! Provider to get current position
final currentPositionProvider = Provider<Duration>((ref) {
  return ref.watch(musicPlayerProvider).currentPosition;
});

//! Riverpod Provider
final musicPlayerProvider =
    NotifierProvider<MusicPlayerNotifier, MusicPlayerState>(() {
      return MusicPlayerNotifier();
    });

//! Provider to get progress percentage
final progressProvider = Provider<double>((ref) {
  final playerState = ref.watch(musicPlayerProvider);
  if (playerState.totalDuration.inMilliseconds == 0) return 0;
  return (playerState.currentPosition.inMilliseconds /
          playerState.totalDuration.inMilliseconds)
      .clamp(0, 1);
});
