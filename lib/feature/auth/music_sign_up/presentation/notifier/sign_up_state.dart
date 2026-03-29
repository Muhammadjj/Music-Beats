import 'package:firebase_auth/firebase_auth.dart';

abstract class SignUpState {}

class SignUpInitial extends SignUpState {}

class SignUpLoading extends SignUpState {}

class SignUpSuccess extends SignUpState {
  SignUpSuccess({required this.user});
  final User user;
}

class SignUpError extends SignUpState {
  SignUpError({required this.message});
  final String message;
}
