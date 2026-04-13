import 'package:riverpod/riverpod.dart';
import 'package:music_beats/feature/music_player/data/services/audio_player_service.dart';

/// Audio Player Service Provider
/// Provides a singleton instance of the audio player service
final audioPlayerServiceProvider = Provider<AudioPlayerService>((ref) {
  return AudioPlayerService();
});
