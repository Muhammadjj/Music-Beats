// ignore_for_file: depend_on_referenced_packages

import 'package:music_beats/core/local_storage/app_shared_preferences.dart';
import 'package:music_beats/core/network/export.dart';
import 'package:music_beats/feature/auth/music_login/data/models/login_request_model.dart';
import 'package:music_beats/feature/auth/music_login/domain/login_provider.dart';
import 'package:music_beats/feature/auth/music_sign_up/data/models/sign_up_request_model.dart';
import 'package:riverpod/riverpod.dart';

abstract class LoginState {}

class LoginInitial extends LoginState {}

class LoginLoading extends LoginState {
  LoginLoading({this.actionType = 'email'});
  final String actionType; // 'email' or 'google'
}

class LoginSuccess extends LoginState {
  LoginSuccess({this.googleAuthData});
  final AuthSignUpRequestModel? googleAuthData;
}

class LoginError extends LoginState {
  LoginError({required this.message});
  final String message;
}

class LoginNotifier extends Notifier<LoginState> {
  @override
  LoginState build() {
    return LoginInitial();
  }

  // ! Login method
  Future<void> login({
    required String email,
    required String password,
  }) async {
    state = LoginLoading();

    try {
      final useCase = ref.watch(loginUseCaseProvider);

      final loginRequest = AuthLoginRequestModel(
        email: email,
        password: password,
      );

      final result = await useCase.call(loginRequest);
      await result.fold(
        //Error case
        (failure) async {
          state = LoginError(message: failure.message);
        },
        //Success case
        (user) async {
          await AppSharedPreferences.saveUserData({
            'uid': user.uid,
            'email': user.email ?? email,
            'displayName': user.displayName ?? '',
          });
          final token = await user.getIdToken();
          if (token != null && token.isNotEmpty) {
            await AppSharedPreferences.saveAuthToken(token);
          }
          state = LoginSuccess();
        },
      );
    } on Failure catch (e) {
      state = LoginError(message: e.toString());
    }
  }

  // ! Google Sign-In method
  Future<void> googleSignIn() async {
    state = LoginLoading(actionType: 'google');

    try {
      final useCase = ref.watch(googleAuthUseCaseProvider);

      final result = await useCase.call();
      await result.fold(
        //Error case
        (failure) async {
          state = LoginError(message: failure.message);
        },
        //Success case
        (googleAuthData) async {
          await AppSharedPreferences.saveUserData({
            'name': googleAuthData.name,
            'email': googleAuthData.email,
            'imageUrl': googleAuthData.imageUrl ?? '',
          });
          // Store Google auth data in the state
          state = LoginSuccess(googleAuthData: googleAuthData);
        },
      );
    } on Failure catch (e) {
      state = LoginError(message: e.toString());
    }
  }
}
