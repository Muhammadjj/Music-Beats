import 'package:firebase_auth/firebase_auth.dart';
import 'package:music_beats/core/usecases/usecases.dart';
import 'package:music_beats/core/utils/type_def.dart';
import 'package:music_beats/feature/auth/music_login/data/models/login_request_model.dart';
import 'package:music_beats/feature/auth/music_login/domain/repo/login_repo.dart';

class LoginUseCase extends UseCaseWithParams<User, LoginRequestModel> {
  LoginUseCase({required this.repository});
  final LoginRepository repository;

  @override
  ResultFuture<User> call(LoginRequestModel loginRequest) async {
    return repository.login(loginRequest);
  }
}
