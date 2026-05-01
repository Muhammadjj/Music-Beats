import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:music_beats/core/network/export.dart';

/// Lightweight wrapper around FirebaseAuth to expose consistent Failure/Either
class FirebaseAuthService {
  FirebaseAuthService({FirebaseAuth? auth})
    : _auth = auth ?? FirebaseAuth.instance;

  final FirebaseAuth _auth;

  Future<Either<Failure, User>> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      final user = userCredential.user;
      if (user == null) return left(Failure(code: 0, message: 'Empty user'));
      return right(user);
    } on FirebaseAuthException catch (e) {
      return left(Failure(code: 0, message: e.message ?? 'Auth error'));
    } catch (e) {
      return left(Failure(code: 0, message: e.toString()));
    }
  }

  Future<Either<Failure, User>> createUserWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final userCredential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      final user = userCredential.user;
      if (user == null) return left(Failure(code: 0, message: 'Empty user'));
      return right(user);
    } on FirebaseAuthException catch (e) {
      return left(Failure(code: 0, message: e.message ?? 'Auth error'));
    } catch (e) {
      return left(Failure(code: 0, message: e.toString()));
    }
  }

  Future<Either<Failure, User>> signInWithCredential(
    AuthCredential credential,
  ) async {
    try {
      final userCredential = await _auth.signInWithCredential(credential);
      final user = userCredential.user;
      if (user == null) return left(Failure(code: 0, message: 'Empty user'));
      return right(user);
    } on FirebaseAuthException catch (e) {
      return left(Failure(code: 0, message: e.message ?? 'Auth error'));
    } catch (e) {
      return left(Failure(code: 0, message: e.toString()));
    }
  }

  Future<Either<Failure, void>> signOut() async {
    try {
      await _auth.signOut();
      return right(null);
    } catch (e) {
      return left(Failure(code: 0, message: e.toString()));
    }
  }
}
