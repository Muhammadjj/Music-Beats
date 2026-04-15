import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:music_beats/core/network/export.dart';
import 'package:music_beats/core/utils/type_def.dart';
import 'package:music_beats/feature/auth/music_login/data/models/login_request_model.dart';
import 'package:music_beats/feature/auth/music_login/data/remote_source/login_remote_data_source.dart';
import 'package:music_beats/feature/auth/music_login/domain/repo/login_repo.dart';
import 'package:music_beats/feature/auth/music_sign_up/data/models/sign_up_request_model.dart';

class LoginRepositoryImpl extends LoginRepository {
  LoginRepositoryImpl({required this.remoteDataSource});
  final LoginRemoteDataSource remoteDataSource;

  @override
  ResultFuture<User> login(AuthLoginRequestModel loginRequest) async {
    try {
      final user = await remoteDataSource.login(loginRequest);
      return right(user);
    } on Failure catch (e) {
      return left(
        ErrorHandler.handle(e).failure!,
      );
    } catch (e) {
      return left(
        ErrorHandler.handle(e).failure!,
      );
    }
  }

  @override
  ResultFuture<AuthSignUpRequestModel> googleSignIn() async {
    try {
      final googleAuthData = await remoteDataSource.googleSignIn();
      return right(googleAuthData);
    } on Failure catch (e) {
      return left(
        ErrorHandler.handle(e).failure!,
      );
    } catch (e) {
      return left(
        ErrorHandler.handle(e).failure!,
      );
    }
  }
}
