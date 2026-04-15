import 'package:music_beats/core/usecases/usecases.dart';
import 'package:music_beats/core/utils/type_def.dart';
import 'package:music_beats/feature/auth/music_login/domain/repo/login_repo.dart';
import 'package:music_beats/feature/auth/music_sign_up/data/models/sign_up_request_model.dart';

class GoogleAuthUseCase extends UseCaseWithOutParams<AuthSignUpRequestModel> {
  GoogleAuthUseCase({required this.repository});
  final LoginRepository repository;

  @override
  ResultFuture<AuthSignUpRequestModel> call() async {
    return repository.googleSignIn();
  }
}
