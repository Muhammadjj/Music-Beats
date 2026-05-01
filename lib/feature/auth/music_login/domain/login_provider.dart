// ignore_for_file: depend_on_referenced_packages

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:music_beats/core/network/services/firebase_auth_service.dart';
import 'package:music_beats/feature/auth/music_login/data/remote_source/login_remote_data_source.dart';
import 'package:music_beats/feature/auth/music_login/data/repository/login_repository_impl.dart';
import 'package:music_beats/feature/auth/music_login/domain/repo/login_repo.dart';
import 'package:music_beats/feature/auth/music_login/domain/usecases/google_auth_usecase.dart';
import 'package:music_beats/feature/auth/music_login/domain/usecases/login_usecase.dart';
import 'package:music_beats/feature/auth/music_login/presentation/notifier/login_notifier.dart';
import 'package:riverpod/riverpod.dart';

//! Firebase instances
final Provider<FirebaseAuth> firebaseAuthProvider = Provider<FirebaseAuth>(
  (ref) => FirebaseAuth.instance,
);

final Provider<FirebaseAuthService> firebaseAuthServiceProvider =
    Provider<FirebaseAuthService>(
      (ref) => FirebaseAuthService(auth: ref.watch(firebaseAuthProvider)),
    );

final Provider<FirebaseFirestore> firebaseFirestoreProvider =
    Provider<FirebaseFirestore>(
      (ref) => FirebaseFirestore.instance,
    );

//! Remote Data Source
final loginRemoteDataSourceProvider = Provider<LoginRemoteDataSource>((ref) {
  return LoginRemoteDataSourceImpl(
    firebaseAuthService: ref.watch(firebaseAuthServiceProvider),
    firebaseFirestore: ref.watch(firebaseFirestoreProvider),
  );
});

//! Repository
final loginRepositoryProvider = Provider<LoginRepository>((ref) {
  return LoginRepositoryImpl(
    remoteDataSource: ref.watch(loginRemoteDataSourceProvider),
  );
});

//! Use Case
final loginUseCaseProvider = Provider<LoginUseCase>((ref) {
  return LoginUseCase(
    repository: ref.watch(loginRepositoryProvider),
  );
});

//! Google Use Case
final googleAuthUseCaseProvider = Provider<GoogleAuthUseCase>((ref) {
  return GoogleAuthUseCase(
    repository: ref.watch(loginRepositoryProvider),
  );
});

//! Notifier Provider
final loginNotifierProvider = NotifierProvider<LoginNotifier, LoginState>(
  LoginNotifier.new,
);
