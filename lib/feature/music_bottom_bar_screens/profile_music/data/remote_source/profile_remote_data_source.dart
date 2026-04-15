import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:music_beats/feature/auth/music_sign_up/data/models/sign_up_request_model.dart';

abstract class ProfileRemoteDataSource {
  Future<AuthSignUpRequestModel> getUserProfile(String uid);
  Future<void> updateUserProfile(AuthSignUpRequestModel profile);
  Future<void> updateProfileImage(String uid, String imageUrl);
}

class ProfileRemoteDataSourceImpl extends ProfileRemoteDataSource {
  ProfileRemoteDataSourceImpl({
    required this.firebaseFirestore,
    required this.firebaseAuth,
  });

  final FirebaseFirestore firebaseFirestore;
  final FirebaseAuth firebaseAuth;

  @override
  Future<AuthSignUpRequestModel> getUserProfile(String uid) async {
    try {
      final doc = await firebaseFirestore.collection('users').doc(uid).get();

      if (!doc.exists) {
        throw Exception('User profile not found');
      }

      log('Profile loaded successfully for uid: $uid');
      return AuthSignUpRequestModel.fromJson(
        doc.data() as Map<String, dynamic>,
      );
    } on FirebaseException catch (e) {
      throw Exception('Firebase error: ${e.message}');
    } catch (e) {
      throw Exception('Failed to load profile: $e');
    }
  }

  @override
  Future<void> updateUserProfile(AuthSignUpRequestModel profile) async {
    try {
      await firebaseFirestore
          .collection('users')
          .doc(profile.uid)
          .update(profile.toJson());

      log('Profile updated successfully for uid: ${profile.uid}');
    } on FirebaseException catch (e) {
      throw Exception('Firebase error: ${e.message}');
    } catch (e) {
      throw Exception('Failed to update profile: $e');
    }
  }

  @override
  Future<void> updateProfileImage(String uid, String imageUrl) async {
    try {
      await firebaseFirestore.collection('users').doc(uid).update({
        'imageUrl': imageUrl,
        'updatedAt': Timestamp.now(),
      });

      log('Profile image updated successfully for uid: $uid');
    } on FirebaseException catch (e) {
      throw Exception('Firebase error: ${e.message}');
    } catch (e) {
      throw Exception('Failed to update profile image: $e');
    }
  }
}
