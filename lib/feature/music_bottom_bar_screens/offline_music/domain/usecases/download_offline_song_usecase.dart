import 'package:music_beats/core/usecases/usecases.dart';
import 'package:music_beats/core/utils/type_def.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/offline_music/domain/entities/offline_song_entity.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/offline_music/domain/repositories/offline_music_repository.dart';

class DownloadOfflineSongParams {
  const DownloadOfflineSongParams({
    required this.sourceUrl,
    required this.title,
    required this.artist,
    required this.album,
    required this.albumArtUrl,
    required this.duration,
  });

  final String sourceUrl;
  final String title;
  final String artist;
  final String album;
  final String albumArtUrl;
  final Duration duration;
}

class DownloadOfflineSongUseCase
    extends UseCaseWithParams<OfflineSongEntity, DownloadOfflineSongParams> {
  const DownloadOfflineSongUseCase(this._repository);

  final OfflineMusicRepository _repository;

  @override
  ResultFuture<OfflineSongEntity> call(DownloadOfflineSongParams params) {
    return _repository.downloadOfflineSong(params);
  }
}
