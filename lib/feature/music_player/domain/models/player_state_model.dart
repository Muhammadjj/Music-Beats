import 'package:music_beats/feature/music_player/domain/models/song_model.dart';

enum PlaybackState { idle, loading, playing, paused, stopped, error }

enum PlayerRepeatMode { off, one, all }

enum ShuffleMode { off, all }

class MusicPlayerState {
  const MusicPlayerState({
    required this.playbackState,
    required this.currentSong,
    required this.playlist,
    required this.currentIndex,
    required this.currentPosition,
    required this.totalDuration,
    required this.isShuffled,
    required this.repeatMode,
    required this.volume,
    required this.playbackSpeed,
    required this.isFavorite,
    required this.errorMessage,
    required this.showMiniPlayer,
    required this.showLyrics,
    required this.showQueue,
  });
  final PlaybackState playbackState;
  final Song? currentSong;
  final List<Song> playlist;
  final int currentIndex;
  final Duration currentPosition;
  final Duration totalDuration;
  final bool isShuffled;
  final PlayerRepeatMode repeatMode;
  final double volume;
  final double playbackSpeed;
  final bool isFavorite;
  final String? errorMessage;
  final bool showMiniPlayer;
  final bool showLyrics;
  final bool showQueue;

  /// Get next song in playlist
  Song? get nextSong {
    if (currentIndex + 1 < playlist.length) {
      return playlist[currentIndex + 1];
    }
    return null;
  }

  /// Get previous song in playlist
  Song? get previousSong {
    if (currentIndex > 0) {
      return playlist[currentIndex - 1];
    }
    return null;
  }

  /// Check if current song is last in playlist
  bool get isLastSong => currentIndex == playlist.length - 1;

  /// Check if current song is first in playlist
  bool get isFirstSong => currentIndex == 0;

  /// Get progress percentage
  double get progressPercentage {
    if (totalDuration.inMilliseconds == 0) return 0;
    return (currentPosition.inMilliseconds / totalDuration.inMilliseconds)
        .clamp(0, 1);
  }

  /// Create a copy with modified fields
  MusicPlayerState copyWith({
    PlaybackState? playbackState,
    Song? currentSong,
    List<Song>? playlist,
    int? currentIndex,
    Duration? currentPosition,
    Duration? totalDuration,
    bool? isShuffled,
    PlayerRepeatMode? repeatMode,
    double? volume,
    double? playbackSpeed,
    bool? isFavorite,
    String? errorMessage,
    bool? showMiniPlayer,
    bool? showLyrics,
    bool? showQueue,
  }) {
    return MusicPlayerState(
      playbackState: playbackState ?? this.playbackState,
      currentSong: currentSong ?? this.currentSong,
      playlist: playlist ?? this.playlist,
      currentIndex: currentIndex ?? this.currentIndex,
      currentPosition: currentPosition ?? this.currentPosition,
      totalDuration: totalDuration ?? this.totalDuration,
      isShuffled: isShuffled ?? this.isShuffled,
      repeatMode: repeatMode ?? this.repeatMode,
      volume: volume ?? this.volume,
      playbackSpeed: playbackSpeed ?? this.playbackSpeed,
      isFavorite: isFavorite ?? this.isFavorite,
      errorMessage: errorMessage ?? this.errorMessage,
      showMiniPlayer: showMiniPlayer ?? this.showMiniPlayer,
      showLyrics: showLyrics ?? this.showLyrics,
      showQueue: showQueue ?? this.showQueue,
    );
  }
}
