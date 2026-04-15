import 'package:music_beats/feature/auth/music_sign_up/data/models/sign_up_request_model.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/profile_music/domain/profile_provider_injection.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/profile_music/domain/usecases/profile_usecases.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/profile_music/presentation/notifier/profile_state.dart';
import 'package:riverpod/riverpod.dart';

class ProfileNotifier extends Notifier<ProfileState> {
  @override
  ProfileState build() {
    return const ProfileInitial();
  }

  ///! Fetch user profile from Firebase
  Future<void> fetchUserProfile(String uid) async {
    state = const ProfileLoading();

    final getUserProfile = ref.read(getUserProfileUseCaseProvider);
    final result = await getUserProfile(uid);

    result.fold(
      (failure) {
        state = ProfileError(failure.message);
      },
      (profile) {
        state = ProfileLoaded(profile);
      },
    );
  }

  ///! Update user profile in Firebase
  Future<void> updateProfile(AuthSignUpRequestModel profile) async {
    state = ProfileUpdating(profile);

    final updateUserProfile = ref.read(updateUserProfileUseCaseProvider);
    final result = await updateUserProfile(profile);

    result.fold(
      (failure) {
        state = ProfileError(failure.message);
      },
      (_) {
        state = ProfileUpdated(profile);
        state = ProfileLoaded(profile);
      },
    );
  }

  ///! Update profile image in Firebase
  Future<void> updateProfileImage(String uid, String imageUrl) async {
    final currentState = state;
    if (currentState is ProfileLoaded) {
      final updatedProfile = currentState.profile.copyWith(imageUrl: imageUrl);
      state = ProfileUpdating(updatedProfile);

      final updateProfileImageUseCase = ref.read(
        updateProfileImageUseCaseProvider,
      );
      final params = UpdateProfileImageParams(uid: uid, imageUrl: imageUrl);
      final result = await updateProfileImageUseCase(params);

      result.fold(
        (failure) {
          state = ProfileError(failure.message);
        },
        (_) {
          state = ProfileUpdated(updatedProfile);
          state = ProfileLoaded(updatedProfile);
        },
      );
    }
  }
}
