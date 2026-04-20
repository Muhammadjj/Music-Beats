// ignore_for_file: only_throw_errors

import 'package:just_audio/just_audio.dart';
import 'package:music_beats/core/network/export.dart';
import 'package:music_beats/feature/music_player/domain/models/music_player_song_model.dart';

class AudioPlayerService {
  AudioPlayerService() {
    _audioPlayer = AudioPlayer();
  }
  late final AudioPlayer _audioPlayer;

  AudioPlayer get audioPlayer => _audioPlayer;

  /// Load a song and prepare for playback
  Future<void> loadSong(MusicPlayerSongModel song) async {
    try {
      await _audioPlayer.setSpeed(1);

      await _audioPlayer.setAudioSource(
        AudioSource.uri(Uri.parse(song.songUrl)),
        initialPosition: Duration.zero,
      );
    } catch (e) {
      throw ErrorHandler.handle(e).failure!;
    }
  }

  /// Play the loaded audio
  Future<void> play() async {
    try {
      await _audioPlayer.play();
    } catch (e) {
      throw ErrorHandler.handle(e).failure!;
    }
  }

  /// Pause playback
  Future<void> pause() async {
    try {
      await _audioPlayer.pause();
    } catch (e) {
      throw ErrorHandler.handle(e).failure!;
    }
  }

  /// Stop playback and reset position
  Future<void> stop() async {
    try {
      await _audioPlayer.stop();
    } catch (e) {
      throw ErrorHandler.handle(e).failure!;
    }
  }

  /// Seek to a specific position
  Future<void> seek(Duration position) async {
    try {
      await _audioPlayer.seek(position);
    } catch (e) {
      throw ErrorHandler.handle(e).failure!;
    }
  }

  /// Set playback speed
  Future<void> setSpeed(double speed) async {
    try {
      await _audioPlayer.setSpeed(speed.clamp(0.5, 2.0));
    } catch (e) {
      throw ErrorHandler.handle(e).failure!;
    }
  }

  /// Set volume (0.0 to 1.0)
  Future<void> setVolume(double volume) async {
    try {
      await _audioPlayer.setVolume(volume.clamp(0.0, 1.0));
    } catch (e) {
      throw ErrorHandler.handle(e).failure!;
    }
  }

  //! Get current position stream
  Stream<Duration> get positionStream => _audioPlayer.positionStream;

  //! Get playback state stream
  Stream<PlayerState> get playerStateStream => _audioPlayer.playerStateStream;

  //! Get duration stream
  Stream<Duration?> get durationStream => _audioPlayer.durationStream;

  //! Dispose the audio player
  Future<void> dispose() async {
    await _audioPlayer.dispose();
  }

  //! Check if audio player is playing
  bool get isPlaying => _audioPlayer.playing;

  //!  Get current position
  Duration get currentPosition => _audioPlayer.position;

  //! Get total duration
  Duration? get duration => _audioPlayer.duration;
}
