import 'package:music_beats/core/usecases/usecases.dart';
import 'package:music_beats/core/utils/type_def.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/offline_music/domain/entities/offline_song_entity.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/offline_music/domain/repositories/offline_music_repository.dart';

class ImportOfflineSongsParams {
  const ImportOfflineSongsParams({required this.sourcePaths});

  final List<String> sourcePaths;
}

class ImportOfflineSongsResult {
  const ImportOfflineSongsResult({
    required this.importedSongs,
    required this.alreadyImportedSongs,
    required this.skippedPaths,
  });

  final List<OfflineSongEntity> importedSongs;
  final List<OfflineSongEntity> alreadyImportedSongs;
  final List<String> skippedPaths;

  int get importedCount => importedSongs.length;
  int get alreadyImportedCount => alreadyImportedSongs.length;
  int get skippedCount => skippedPaths.length + alreadyImportedSongs.length;

  List<OfflineSongEntity> get processedSongs => <OfflineSongEntity>[
    ...importedSongs,
    ...alreadyImportedSongs,
  ];
}

class ImportOfflineSongsUseCase
    extends
        UseCaseWithParams<ImportOfflineSongsResult, ImportOfflineSongsParams> {
  const ImportOfflineSongsUseCase(this._repository);

  final OfflineMusicRepository _repository;

  @override
  ResultFuture<ImportOfflineSongsResult> call(ImportOfflineSongsParams params) {
    return _repository.importOfflineSongs(params);
  }
}
