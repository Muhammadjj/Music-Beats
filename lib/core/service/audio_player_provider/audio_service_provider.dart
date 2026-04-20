import 'package:music_beats/core/service/audio_player_provider/audio_player_service.dart';
import 'package:riverpod/riverpod.dart';

//! Provides a singleton instance of the audio player service
final audioPlayerServiceProvider = Provider<AudioPlayerService>((ref) {
  return AudioPlayerService();
});
