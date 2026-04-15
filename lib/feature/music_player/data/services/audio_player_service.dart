import 'package:just_audio/just_audio.dart';
import 'package:music_beats/feature/music_player/domain/models/song_model.dart';

/// Generic Audio Player Service using just_audio
/// Location: lib/feature/music_player/data/services/
/// This service can be used anywhere in the app for audio playback
class AudioPlayerService {
  AudioPlayerService() {
    _audioPlayer = AudioPlayer();
  }
  late final AudioPlayer _audioPlayer;

  /// Get the underlying AudioPlayer instance
  AudioPlayer get audioPlayer => _audioPlayer;

  /// Load a song and prepare for playback
  /// Parameter: song from lib/feature/music_player/domain/models/song_model.dart
  Future<void> loadSong(MusicPlayerSongModel song) async {
    try {
      // Set speed before loading
      await _audioPlayer.setSpeed(1.0);

      // Load the song URL
      await _audioPlayer.setAudioSource(
        AudioSource.uri(Uri.parse(song.songUrl)),
        initialPosition: Duration.zero,
      );
    } catch (e) {
      throw Exception('Failed to load song: ${song.title}. Error: $e');
    }
  }

  /// Play the loaded audio
  Future<void> play() async {
    try {
      await _audioPlayer.play();
    } catch (e) {
      throw Exception('Failed to play audio: $e');
    }
  }

  /// Pause playback
  Future<void> pause() async {
    try {
      await _audioPlayer.pause();
    } catch (e) {
      throw Exception('Failed to pause audio: $e');
    }
  }

  /// Stop playback and reset position
  Future<void> stop() async {
    try {
      await _audioPlayer.stop();
    } catch (e) {
      throw Exception('Failed to stop audio: $e');
    }
  }

  /// Seek to a specific position
  Future<void> seek(Duration position) async {
    try {
      await _audioPlayer.seek(position);
    } catch (e) {
      throw Exception('Failed to seek: $e');
    }
  }

  /// Set playback speed
  Future<void> setSpeed(double speed) async {
    try {
      await _audioPlayer.setSpeed(speed.clamp(0.5, 2.0));
    } catch (e) {
      throw Exception('Failed to set speed: $e');
    }
  }

  /// Set volume (0.0 to 1.0)
  Future<void> setVolume(double volume) async {
    try {
      await _audioPlayer.setVolume(volume.clamp(0.0, 1.0));
    } catch (e) {
      throw Exception('Failed to set volume: $e');
    }
  }

  /// Get current position stream
  Stream<Duration> get positionStream => _audioPlayer.positionStream;

  /// Get playback state stream
  Stream<PlayerState> get playerStateStream => _audioPlayer.playerStateStream;

  /// Get duration stream
  Stream<Duration?> get durationStream => _audioPlayer.durationStream;

  /// Dispose the audio player
  Future<void> dispose() async {
    await _audioPlayer.dispose();
  }

  /// Check if audio player is playing
  bool get isPlaying => _audioPlayer.playing;

  /// Get current position
  Duration get currentPosition => _audioPlayer.position;

  /// Get total duration
  Duration? get duration => _audioPlayer.duration;
}
