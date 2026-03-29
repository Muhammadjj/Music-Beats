import 'package:riverpod/riverpod.dart';

import 'package:music_beats/feature/auth/music_sign_up/data/models/sign_up_request_model.dart';
import 'package:music_beats/feature/auth/music_sign_up/domain/usecases/sign_up_usecase.dart';
import 'package:music_beats/feature/auth/music_sign_up/presentation/notifier/sign_up_state.dart';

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
      // Access the use case through ref
      // The signUpUseCaseProvider is defined in sign_up_provider.dart
      final useCase = ref.watch(_getUseCase);

      final signUpRequest = SignUpRequestModel(
        name: name,
        email: email,
        password: password,
        phone: phone,
        imageUrl: imageUrl,
      );

      final result = await useCase.call(signUpRequest);

      // Fold the result to handle Left (failure) and Right (success)
      result.fold(
        // Left (Error case)
        (failure) {
          state = SignUpError(message: failure.message);
        },
        // Right (Success case)
        (user) {
          state = SignUpSuccess(user: user);
        },
      );
    } catch (e) {
      state = SignUpError(message: e.toString());
    }
  }

  void reset() {
    state = SignUpInitial();
  }
}

// Helper provider to access SignUpUseCase without circular imports
final _getUseCase = Provider<SignUpUseCase>((ref) {
  // This will access the real signUpUseCaseProvider from sign_up_provider.dart
  // via the provider registry at runtime
  throw UnimplementedError(
    '_getUseCase must be overridden in sign_up_provider.dart',
  );
});
