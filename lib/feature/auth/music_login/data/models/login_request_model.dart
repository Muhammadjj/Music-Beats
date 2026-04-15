/// Auth Login Request Model
/// Location: lib/feature/auth/music_login/data/models/
/// API request payload for user login
class AuthLoginRequestModel {
  AuthLoginRequestModel({
    required this.email,
    required this.password,
  });
  final String email;
  final String password;

  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'password': password,
    };
  }
}
