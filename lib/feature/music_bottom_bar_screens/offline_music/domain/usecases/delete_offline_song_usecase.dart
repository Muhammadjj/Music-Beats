import 'package:music_beats/core/usecases/usecases.dart';
import 'package:music_beats/core/utils/type_def.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/offline_music/domain/entities/offline_song_entity.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/offline_music/domain/repositories/offline_music_repository.dart';

class DeleteOfflineSongParams {
  const DeleteOfflineSongParams({required this.song});
  final OfflineSongEntity song;
}

class DeleteOfflineSongUseCase
    extends UseCaseWithParams<bool, DeleteOfflineSongParams> {
  const DeleteOfflineSongUseCase(this._repository);

  final OfflineMusicRepository _repository;

  @override
  ResultFuture<bool> call(DeleteOfflineSongParams params) {
    return _repository.deleteOfflineSong(params.song);
  }
}
