import 'dart:developer' as developer;

import 'package:music_beats/core/usecases/usecases.dart';
import 'package:music_beats/core/utils/type_def.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/offline_music/domain/entities/offline_song_entity.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/offline_music/domain/repositories/offline_music_repository.dart';

class FetchAllOfflineSongsUseCase
    extends UseCaseWithOutParams<List<OfflineSongEntity>> {
  const FetchAllOfflineSongsUseCase(this._repository);

  final OfflineMusicRepository _repository;

  @override
  ResultFuture<List<OfflineSongEntity>> call() {
    developer.log(
      'FetchAllOfflineSongsUseCase invoked',
      name: 'OfflineMusicUseCase',
    );
    return _repository.fetchAllOfflineSongs();
  }
}
