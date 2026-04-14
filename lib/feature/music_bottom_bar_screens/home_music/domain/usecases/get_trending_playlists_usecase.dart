import 'package:music_beats/core/usecases/usecases.dart';
import 'package:music_beats/core/utils/type_def.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home_music/data/models/playlist_model.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home_music/data/repositories/home_repository_impl.dart';

class GetTrendingPlaylistsUseCase
    extends UseCaseWithOutParams<List<PlaylistModel>> {
  const GetTrendingPlaylistsUseCase({required HomeRepository repository})
    : _repository = repository;
  final HomeRepository _repository;

  @override
  ResultFuture<List<PlaylistModel>> call() {
    return _repository.getTrendingPlaylists();
  }
}
