import 'package:music_beats/feature/music_bottom_bar_screens/home_music/data/models/track_model.dart';
import 'package:music_beats/feature/music_player/domain/models/song_model.dart';

class HomeMusicItemModel {
  factory HomeMusicItemModel.fromTrackModel(TrackModel track) {
    return HomeMusicItemModel(
      id: track.id,
      title: track.title,
      subtitle: track.artist,
      image: track.imageUrl,
      duration: track.duration.toString(),
      artist: track.artist,
    );
  }

  HomeMusicItemModel({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.image,
    this.duration,
    this.artist,
  });

  factory HomeMusicItemModel.fromSongModel(Song song) {
    return HomeMusicItemModel(
      id: song.id,
      title: song.title,
      subtitle: song.artist,
      image: song.albumArtUrl,
      duration: song.duration.toString(),
      artist: song.artist,
    );
  }
  final String id;
  final String title;
  final String subtitle;
  final String image;
  final String? duration;
  final String? artist;
}
