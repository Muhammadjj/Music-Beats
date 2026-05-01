import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:music_beats/core/network/services/firebase_auth_service.dart';
import 'package:music_beats/feature/auth/music_sign_up/data/remote_source/sign_up_remote_data_source.dart';
import 'package:music_beats/feature/auth/music_sign_up/data/repository/sign_up_repository_impl.dart';
import 'package:music_beats/feature/auth/music_sign_up/domain/repo/sign_up_repo.dart';
import 'package:music_beats/feature/auth/music_sign_up/domain/usecases/sign_up_usecase.dart';
import 'package:music_beats/feature/auth/music_sign_up/presentation/notifier/sign_up_notifier.dart';
import 'package:riverpod/riverpod.dart';

//! Firebase instances
final Provider<FirebaseAuth> firebaseAuthProvider = Provider(
  (ref) => FirebaseAuth.instance,
);

final Provider<FirebaseAuthService> firebaseAuthServiceProvider =
    Provider<FirebaseAuthService>(
      (ref) => FirebaseAuthService(auth: ref.watch(firebaseAuthProvider)),
    );

final Provider<FirebaseFirestore> firebaseFirestoreProvider = Provider(
  (ref) => FirebaseFirestore.instance,
);

//! Remote Data Source
final signUpRemoteDataSourceProvider = Provider<SignUpRemoteDataSource>((ref) {
  return SignUpRemoteDataSourceImpl(
    firebaseAuthService: ref.watch(firebaseAuthServiceProvider),
    firebaseFirestore: ref.watch(firebaseFirestoreProvider),
  );
});

//! Repository
final signUpRepositoryProvider = Provider<SignUpRepository>((ref) {
  return SignUpRepositoryImpl(
    remoteDataSource: ref.watch(signUpRemoteDataSourceProvider),
  );
});

//! Use Case
final signUpUseCaseProvider = Provider<SignUpUseCase>((ref) {
  return SignUpUseCase(
    repository: ref.watch(signUpRepositoryProvider),
  );
});

//! Notifier Provider
final signUpNotifierProvider = NotifierProvider<SignUpNotifier, SignUpState>(
  SignUpNotifier.new,
);
