import 'package:firebase_auth/firebase_auth.dart';
import 'package:music_beats/core/usecases/usecases.dart';
import 'package:music_beats/core/utils/type_def.dart';
import 'package:music_beats/feature/auth/music_sign_up/data/models/sign_up_request_model.dart';
import 'package:music_beats/feature/auth/music_sign_up/domain/repo/sign_up_repo.dart';

class SignUpUseCase extends UseCaseWithParams<User, AuthSignUpRequestModel> {
  SignUpUseCase({required this.repository});
  final SignUpRepository repository;

  @override
  ResultFuture<User> call(AuthSignUpRequestModel signUpRequest) async {
    return repository.signUp(signUpRequest);
  }
}
