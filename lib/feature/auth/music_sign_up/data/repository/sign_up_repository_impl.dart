import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:music_beats/core/network/export.dart';
import 'package:music_beats/core/utils/type_def.dart';
import 'package:music_beats/feature/auth/music_sign_up/data/models/sign_up_request_model.dart';
import 'package:music_beats/feature/auth/music_sign_up/data/remote_source/sign_up_remote_data_source.dart';
import 'package:music_beats/feature/auth/music_sign_up/domain/repo/sign_up_repo.dart';

class SignUpRepositoryImpl extends SignUpRepository {
  SignUpRepositoryImpl({required this.remoteDataSource});
  final SignUpRemoteDataSource remoteDataSource;

  @override
  ResultFuture<User> signUp(AuthSignUpRequestModel signUpRequest) async {
    try {
      final user = await remoteDataSource.signUp(signUpRequest);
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
}
