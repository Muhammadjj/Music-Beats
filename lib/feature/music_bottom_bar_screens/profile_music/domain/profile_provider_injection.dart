import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/profile_music/data/remote_source/profile_remote_data_source.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/profile_music/data/repository/profile_repository_impl.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/profile_music/domain/repo/profile_repo.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/profile_music/domain/usecases/profile_usecases.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/profile_music/presentation/notifier/profile_notifier.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/profile_music/presentation/notifier/profile_state.dart';

//! Firebase Instances
final firebaseAuthProvider = Provider<FirebaseAuth>((ref) {
  return FirebaseAuth.instance;
});

final firebaseFirestoreProvider = Provider<FirebaseFirestore>((ref) {
  return FirebaseFirestore.instance;
});

//! Remote Data Source
final profileRemoteDataSourceProvider = Provider<ProfileRemoteDataSource>((
  ref,
) {
  final firebaseAuth = ref.watch(firebaseAuthProvider);
  final firebaseFirestore = ref.watch(firebaseFirestoreProvider);

  return ProfileRemoteDataSourceImpl(
    firebaseFirestore: firebaseFirestore,
    firebaseAuth: firebaseAuth,
  );
});

//! Repository
final profileRepositoryProvider = Provider<ProfileRepository>((ref) {
  final remoteDataSource = ref.watch(profileRemoteDataSourceProvider);
  return ProfileRepositoryImpl(remoteDataSource: remoteDataSource);
});

//! Use Cases
final getUserProfileUseCaseProvider = Provider<GetUserProfileUseCase>((ref) {
  final repository = ref.watch(profileRepositoryProvider);
  return GetUserProfileUseCase(repository: repository);
});

final updateUserProfileUseCaseProvider = Provider<UpdateUserProfileUseCase>((
  ref,
) {
  final repository = ref.watch(profileRepositoryProvider);
  return UpdateUserProfileUseCase(repository: repository);
});

final updateProfileImageUseCaseProvider = Provider<UpdateProfileImageUseCase>((
  ref,
) {
  final repository = ref.watch(profileRepositoryProvider);
  return UpdateProfileImageUseCase(repository: repository);
});

//! State Notifier
final profileNotifierProvider = NotifierProvider<ProfileNotifier, ProfileState>(
  ProfileNotifier.new,
);
