import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:music_beats/core/config/google_auth_config.dart';
import 'package:music_beats/core/extension/extension.dart';
import 'package:music_beats/feature/auth/music_login/data/models/login_request_model.dart';
import 'package:music_beats/feature/auth/music_sign_up/data/models/sign_up_request_model.dart';

// ignore: one_member_abstracts
abstract class LoginRemoteDataSource {
  Future<User> login(AuthLoginRequestModel loginRequest);
  Future<AuthSignUpRequestModel> googleSignIn();
}

class LoginRemoteDataSourceImpl extends LoginRemoteDataSource {
  LoginRemoteDataSourceImpl({
    required this.firebaseAuth,
    required this.firebaseFirestore,
  });
  final FirebaseAuth firebaseAuth;
  final FirebaseFirestore firebaseFirestore;
  // ! Login method implementation
  @override
  Future<User> login(AuthLoginRequestModel loginRequest) async {
    try {
      //* Sign in user with Firebase Authentication
      final userCredential = await firebaseAuth.signInWithEmailAndPassword(
        email: loginRequest.email,
        password: loginRequest.password,
      );

      final user = userCredential.user;
      if (user == null) {
        throw Exception('Failed to login user');
      }

      log('User logged in successfully: ${user.uid}');
      return user;
    } on FirebaseAuthException catch (e) {
      throw Exception(e.getLoginErrorMessage());
    } catch (e) {
      throw Exception('Login failed: $e');
    }
  }

  // ! Google Sign-In method implementation
  @override
  Future<AuthSignUpRequestModel> googleSignIn() async {
    try {
      // Initialize Google Sign-In
      final googleSignIn = GoogleSignIn.instance;

      await googleSignIn.initialize(
        clientId: GoogleAuthConfig.clientId,
        serverClientId: GoogleAuthConfig.serverClientId,
      );

      // Trigger Google Sign-In
      final GoogleSignInAccount? googleSignInAccount = await googleSignIn
          .authenticate();

      if (googleSignInAccount == null) {
        throw Exception('Google Sign-In cancelled by user');
      }

      // Get authentication tokens
      final googleAuth = await googleSignInAccount.authentication;

      // Create Firebase credential
      final credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
      );

      // Sign in with Firebase
      final userCredential = await firebaseAuth.signInWithCredential(
        credential,
      );

      final user = userCredential.user;
      if (user == null) {
        throw Exception('Failed to get user from Firebase');
      }

      // Extract user profile data from Google Sign-In
      final name = googleSignInAccount.displayName ?? 'User';
      final email = googleSignInAccount.email;
      final photoUrl = googleSignInAccount.photoUrl;

      log('✅ Google Sign-In successful: ${user.uid}');
      log('📋 User Data - Name: $name, Email: $email, Photo: $photoUrl');

      // Create AuthSignUpRequestModel with extracted data
      final signUpModel = AuthSignUpRequestModel(
        name: name,
        email: email,
        imageUrl: photoUrl,
        phone: '',
        password: '',
      );

      //! Save user data to Firestore
      await _saveUserToFirestore(user.uid, signUpModel);

      log('💾 User data saved to Firestore');

      return signUpModel;
    } on FirebaseAuthException catch (e) {
      throw Exception(e.getGoogleAuthErrorMessage());
    } catch (e) {
      throw Exception('Google Sign-In failed: $e');
    }
  }

  //! Helper method to save user data to Firestore
  Future<void> _saveUserToFirestore(
    String uid,
    AuthSignUpRequestModel signUpModel,
  ) async {
    try {
      await firebaseFirestore.collection('users').doc(uid).set(
        {
          ...signUpModel.toJson(),
          'uid': uid,
          'updatedAt': DateTime.now().toIso8601String(),
        },
        SetOptions(merge: true), // Merge with existing data if user exists
      );
      log('✅ User data stored in Firestore at users/$uid');
    } catch (e) {
      log('❌ Failed to save user data to Firestore: $e');
      rethrow;
    }
  }
}
