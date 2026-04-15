import 'package:jiosaavn/jiosaavn.dart';
import 'package:music_beats/core/usecases/usecases.dart';
import 'package:music_beats/core/utils/type_def.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home_music/data/repositories/home_repository_impl.dart';

class GetTopChartsUseCase extends UseCaseWithOutParams<List<AlbumResponse>> {
  const GetTopChartsUseCase({required HomeRepository repository})
    : _repository = repository;
  final HomeRepository _repository;

  @override
  ResultFuture<List<AlbumResponse>> call() {
    return _repository.getTopCharts();
  }
}
