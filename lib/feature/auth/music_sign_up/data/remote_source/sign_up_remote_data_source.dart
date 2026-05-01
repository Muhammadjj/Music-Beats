import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:music_beats/feature/auth/music_sign_up/data/models/sign_up_request_model.dart';
import 'package:music_beats/core/network/services/firebase_auth_service.dart';

// ignore: one_member_abstracts
abstract class SignUpRemoteDataSource {
  Future<User> signUp(AuthSignUpRequestModel signUpRequest);
}

class SignUpRemoteDataSourceImpl extends SignUpRemoteDataSource {
  SignUpRemoteDataSourceImpl({
    required this.firebaseAuthService,
    required this.firebaseFirestore,
  });
  final FirebaseAuthService firebaseAuthService;
  final FirebaseFirestore firebaseFirestore;

  @override
  Future<User> signUp(AuthSignUpRequestModel signUpRequest) async {
    try {
      final res = await firebaseAuthService.createUserWithEmailAndPassword(
        email: signUpRequest.email,
        password: signUpRequest.password,
      );

      final user = res.fold((failure) => null, (u) => u);
      if (user == null) {
        throw Exception('Failed to create user');
      }

      // Save user data to Firestore
      await firebaseFirestore.collection('users').doc(user.uid).set(
        {
          'uid': user.uid,
          'email': signUpRequest.email,
          'name': signUpRequest.name,
          'phone': signUpRequest.phone ?? '',
          'password': signUpRequest.password,
          'imageUrl': signUpRequest.imageUrl ?? '',
          'createdAt': DateTime.now().toIso8601String(),
          'updatedAt': DateTime.now().toIso8601String(),
          'bio': '',
          'favoriteGenre': '',
          'favoriteArtist': '',
          'totalSongsLiked': '',
          'isPrivateProfile': '',
        },
      );
      log('User signed up successfully: ${user.uid}');
      return user;
    } catch (e) {
      throw Exception('Sign up failed: $e');
    }
  }
}
