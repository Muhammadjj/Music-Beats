import 'package:music_beats/core/usecases/usecases.dart';
import 'package:music_beats/core/utils/type_def.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home_music/data/models/track_model.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home_music/data/repositories/home_repository_impl.dart';

class GetTopChartsParams {
  GetTopChartsParams({required this.limit});
  final int limit;
}

class GetTopChartsUseCase
    extends UseCaseWithParams<List<HomeMusicTrackModel>, GetTopChartsParams> {
  const GetTopChartsUseCase({required HomeRepository repository})
    : _repository = repository;
  final HomeRepository _repository;

  @override
  ResultFuture<List<HomeMusicTrackModel>> call(GetTopChartsParams params) {
    return _repository.getTopCharts(params.limit);
  }
}
