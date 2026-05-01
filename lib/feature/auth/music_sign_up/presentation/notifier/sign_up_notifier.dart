import 'package:firebase_auth/firebase_auth.dart';
import 'package:music_beats/core/local_storage/app_shared_preferences.dart';
import 'package:music_beats/core/network/export.dart';
import 'package:music_beats/feature/auth/music_sign_up/data/models/sign_up_request_model.dart';
import 'package:music_beats/feature/auth/music_sign_up/domain/sign_up_provider_injection.dart';
import 'package:riverpod/riverpod.dart';

abstract class SignUpState {}

class SignUpInitial extends SignUpState {}

class SignUpLoading extends SignUpState {}

class SignUpSuccess extends SignUpState {
  SignUpSuccess({required this.user});
  final User user;
}

class SignUpError extends SignUpState {
  SignUpError({required this.message});
  final String message;
}

//! Sign Up Notifier
class SignUpNotifier extends Notifier<SignUpState> {
  @override
  SignUpState build() {
    return SignUpInitial();
  }

  Future<void> signUp({
    required String name,
    required String email,
    required String password,
    String? phone,
    String? imageUrl,
  }) async {
    state = SignUpLoading();

    try {
      // Access the use case through ref using signUpUseCaseProvider
      final useCase = ref.watch(signUpUseCaseProvider);

      final signUpRequest = AuthSignUpRequestModel(
        name: name,
        email: email,
        password: password,
        phone: phone,
        imageUrl: imageUrl,
      );

      final result = await useCase.call(signUpRequest);

      await result.fold(
        //Error case
        (failure) async {
          state = SignUpError(message: failure.message);
        },
        //Success case
        (user) async {
          await AppSharedPreferences.saveUserData({
            'uid': user.uid,
            'name': name,
            'email': email,
            'phone': phone ?? '',
            'imageUrl': imageUrl ?? '',
          });
          final token = await user.getIdToken();
          if (token != null && token.isNotEmpty) {
            await AppSharedPreferences.saveAuthToken(token);
          }
          state = SignUpSuccess(user: user);
        },
      );
    } on Failure catch (e) {
      state = SignUpError(message: e.toString());
    }
  }

  void reset() {
    state = SignUpInitial();
  }
}
