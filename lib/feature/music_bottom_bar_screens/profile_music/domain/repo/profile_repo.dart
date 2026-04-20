import 'package:music_beats/core/utils/type_def.dart';
import 'package:music_beats/feature/auth/music_sign_up/data/models/sign_up_request_model.dart';

abstract class ProfileRepository {
  ResultFuture<AuthSignUpRequestModel> getUserProfile(String uid);
  ResultFuture<void> updateUserProfile(AuthSignUpRequestModel profile);
  ResultFuture<void> updateProfileImage(String uid, String imageUrl);
}
