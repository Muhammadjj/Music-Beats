import 'package:firebase_auth/firebase_auth.dart';
import 'package:music_beats/core/utils/type_def.dart';
import 'package:music_beats/feature/auth/music_login/data/models/login_request_model.dart';
import 'package:music_beats/feature/auth/music_sign_up/data/models/sign_up_request_model.dart';

abstract class LoginRepository {
  ResultFuture<User> login(AuthLoginRequestModel loginRequest);
  ResultFuture<AuthSignUpRequestModel> googleSignIn();
}
