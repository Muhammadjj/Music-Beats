import 'package:music_beats/core/usecases/usecases.dart';
import 'package:music_beats/core/utils/type_def.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/offline_music/domain/repositories/offline_music_repository.dart';

class DeleteAllOfflineSongsUseCase extends UseCaseWithOutParams<bool> {
  const DeleteAllOfflineSongsUseCase(this._repository);

  final OfflineMusicRepository _repository;

  @override
  ResultFuture<bool> call() {
    return _repository.deleteAllOfflineSongs();
  }
}
