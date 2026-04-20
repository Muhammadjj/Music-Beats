import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:music_beats/feature/auth/music_sign_up/data/models/sign_up_request_model.dart';

// ignore: one_member_abstracts
abstract class SignUpRemoteDataSource {
  Future<User> signUp(AuthSignUpRequestModel signUpRequest);
}

class SignUpRemoteDataSourceImpl extends SignUpRemoteDataSource {
  SignUpRemoteDataSourceImpl({
    required this.firebaseAuth,
    required this.firebaseFirestore,
  });
  final FirebaseAuth firebaseAuth;
  final FirebaseFirestore firebaseFirestore;

  @override
  Future<User> signUp(AuthSignUpRequestModel signUpRequest) async {
    try {
      //* Create user in Firebase Authentication
      final userCredential = await firebaseAuth.createUserWithEmailAndPassword(
        email: signUpRequest.email,
        password: signUpRequest.password,
      );

      final user = userCredential.user;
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
    } on FirebaseAuthException catch (e) {
      throw Exception(_handleAuthException(e));
    } catch (e) {
      throw Exception('Sign up failed: $e');
    }
  }

  String _handleAuthException(FirebaseAuthException e) {
    switch (e.code) {
      case 'weak-password':
        return 'The password provided is too weak.';
      case 'email-already-in-use':
        return 'The account already exists for that email.';
      case 'invalid-email':
        return 'The email address is badly formatted.';
      case 'operation-not-allowed':
        return 'Email/password accounts are not enabled.';
      default:
        return 'Authentication failed: ${e.message}';
    }
  }
}
