import 'package:music_beats/core/usecases/usecases.dart';
import 'package:music_beats/core/utils/type_def.dart';
import 'package:music_beats/feature/auth/music_sign_up/data/models/sign_up_request_model.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/profile_music/domain/repo/profile_repo.dart';

//! Get User Profile Use Case
class GetUserProfileUseCase
    extends UseCaseWithParams<AuthSignUpRequestModel, String> {
  GetUserProfileUseCase({required this.repository});

  final ProfileRepository repository;

  @override
  ResultFuture<AuthSignUpRequestModel> call(String uid) async {
    return repository.getUserProfile(uid);
  }
}

//! Update User Profile Use Case
class UpdateUserProfileUseCase
    extends UseCaseWithParams<void, AuthSignUpRequestModel> {
  UpdateUserProfileUseCase({required this.repository});

  final ProfileRepository repository;

  @override
  ResultFuture<void> call(AuthSignUpRequestModel profile) async {
    return repository.updateUserProfile(profile);
  }
}

//! Update Profile Image Use Case
class UpdateProfileImageParams {
  UpdateProfileImageParams({
    required this.uid,
    required this.imageUrl,
  });

  final String uid;
  final String imageUrl;
}

class UpdateProfileImageUseCase
    extends UseCaseWithParams<void, UpdateProfileImageParams> {
  UpdateProfileImageUseCase({required this.repository});

  final ProfileRepository repository;

  @override
  ResultFuture<void> call(UpdateProfileImageParams params) async {
    return repository.updateProfileImage(params.uid, params.imageUrl);
  }
}
