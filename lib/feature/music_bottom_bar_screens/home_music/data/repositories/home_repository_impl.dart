import 'package:dartz/dartz.dart';
import 'package:music_beats/core/network/export.dart';
import 'package:music_beats/core/utils/type_def.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home_music/data/datasources/jiosaavn_remote_data_source.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home_music/data/models/playlist_model.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home_music/data/models/track_model.dart';

abstract class HomeRepository {
  ResultFuture<List<HomeMusicPlaylistModel>> getTrendingPlaylists();
  ResultFuture<List<HomeMusicTrackModel>> getTopCharts(int limit);
  ResultFuture<List<HomeMusicTrackModel>> getDailyTrending();
}

class HomeRepositoryImpl implements HomeRepository {
  final JioSaavnRemoteDataSource remoteDataSource;

  HomeRepositoryImpl({required this.remoteDataSource});

  @override
  ResultFuture<List<HomeMusicPlaylistModel>> getTrendingPlaylists() async {
    try {
      final result = await remoteDataSource.getTrendingPlaylists();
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
  ResultFuture<List<HomeMusicTrackModel>> getTopCharts(int limit) async {
    try {
      final result = await remoteDataSource.getTopCharts(limit);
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
