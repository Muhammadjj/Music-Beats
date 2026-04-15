import 'package:dartz/dartz.dart';
import 'package:jiosaavn/jiosaavn.dart';
import 'package:music_beats/core/network/export.dart';
import 'package:music_beats/core/utils/type_def.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home_music/data/datasources/jiosaavn_remote_data_source.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home_music/data/models/track_model.dart';

abstract class HomeRepository {
  ResultFuture<List<AlbumResponse>> getTopCharts();
  ResultFuture<List<HomeMusicTrackModel>> getDailyTrending();
}

class HomeRepositoryImpl implements HomeRepository {
  HomeRepositoryImpl({required this.remoteDataSource});
  final JioSaavnRemoteDataSource remoteDataSource;

  @override
  ResultFuture<List<AlbumResponse>> getTopCharts() async {
    try {
      final result = await remoteDataSource.getTopCharts();
      return Right(result);
    } on Exception catch (e) {
      return Left(
        Failure(
          code: 500,
          message: e.toString(),
        ),
      );
    }
  }

  @override
  ResultFuture<List<HomeMusicTrackModel>> getDailyTrending() async {
    try {
      final result = await remoteDataSource.getDailyTrending();
      return Right(result);
    } on Exception catch (e) {
      return Left(
        Failure(
          code: 500,
          message: e.toString(),
        ),
      );
    }
  }
}
