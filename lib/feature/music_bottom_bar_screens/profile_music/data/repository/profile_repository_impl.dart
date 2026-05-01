import 'package:dartz/dartz.dart';
import 'package:music_beats/core/network/export.dart';
import 'package:music_beats/core/utils/type_def.dart';
import 'package:music_beats/feature/auth/music_sign_up/data/models/sign_up_request_model.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/profile_music/data/remote_source/profile_remote_data_source.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/profile_music/domain/repo/profile_repo.dart';

class ProfileRepositoryImpl extends ProfileRepository {
  ProfileRepositoryImpl({required this.remoteDataSource});

  final ProfileRemoteDataSource remoteDataSource;

  @override
  ResultFuture<AuthSignUpRequestModel> getUserProfile(String uid) async {
    try {
      final profile = await remoteDataSource.getUserProfile(uid);
      return right(profile);
    } on Failure catch (e) {
      return left(ErrorHandler.handle(e).failure!);
    } on Exception catch (e) {
      return left(ErrorHandler.handle(e).failure!);
    }
  }

  @override
  ResultFuture<void> updateUserProfile(AuthSignUpRequestModel profile) async {
    try {
      await remoteDataSource.updateUserProfile(profile);
      return right(null);
    } on Failure catch (e) {
      return left(ErrorHandler.handle(e).failure!);
    } on Exception catch (e) {
      return left(ErrorHandler.handle(e).failure!);
    }
  }

  @override
  ResultFuture<void> updateProfileImage(String uid, String imageUrl) async {
    try {
      await remoteDataSource.updateProfileImage(uid, imageUrl);
      return right(null);
    } on Failure catch (e) {
      return left(ErrorHandler.handle(e).failure!);
    } on Exception catch (e) {
      return left(ErrorHandler.handle(e).failure!);
    }
  }
}
