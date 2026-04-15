import 'package:music_beats/feature/auth/music_sign_up/data/models/sign_up_request_model.dart';

abstract class ProfileState {
  const ProfileState();
}

class ProfileInitial extends ProfileState {
  const ProfileInitial();
}

class ProfileLoading extends ProfileState {
  const ProfileLoading();
}

class ProfileLoaded extends ProfileState {
  const ProfileLoaded(this.profile);

  final AuthSignUpRequestModel profile;
}

class ProfileUpdating extends ProfileState {
  const ProfileUpdating(this.profile);

  final AuthSignUpRequestModel profile;
}

class ProfileUpdated extends ProfileState {
  const ProfileUpdated(this.profile);

  final AuthSignUpRequestModel profile;
}

class ProfileError extends ProfileState {
  const ProfileError(this.message);

  final String message;
}
