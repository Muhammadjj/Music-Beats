/// Failure Model
/// Represents network failure objects and error states

part of '../export.dart';

class Failure {
  Failure( {required this.code, required this.message});

  int code;
  String message;
}

class ServerFailure extends Failure {
  ServerFailure({required super.code, required super.message});
}

class CacheFailure extends Failure {
  CacheFailure({required super.code, required super.message});
}

class NetworkFailure extends Failure {
  NetworkFailure({required super.code, required super.message});
}

class TimeoutFailure extends Failure {
  TimeoutFailure({required super.code, required super.message});
}

class AuthFailure extends Failure {
  AuthFailure({required super.code, required super.message});
}
