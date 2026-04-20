import 'package:jiosaavn/jiosaavn.dart';
import 'package:music_beats/core/utils/type_def.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home_music/data/models/track_model.dart';

abstract class HomeRepository {
  ResultFuture<List<AlbumResponse>> getTopCharts();
  ResultFuture<List<HomeMusicTrackModel>> getDailyTrending();
}
