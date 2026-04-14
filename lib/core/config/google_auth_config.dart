import 'package:flutter_dotenv/flutter_dotenv.dart';

/// Google Sign-In configuration constants loaded from .env file
class GoogleAuthConfig {
  //* Google Sign-In Client ID (for Android and Web)
  static String get clientId {
    final value = dotenv.env['GOOGLE_CLIENT_ID'];
    if (value == null || value.isEmpty) {
      throw Exception(
        'GOOGLE_CLIENT_ID not found in .env file. Please add it to .env file.',
      );
    }
    return value;
  }

  //* Google Sign-In Server Client ID (for backend/server)
  static String get serverClientId {
    final value = dotenv.env['GOOGLE_SERVER_CLIENT_ID'];
    if (value == null || value.isEmpty) {
      throw Exception(
        'GOOGLE_SERVER_CLIENT_ID not found in .env file. Please add it to .env file.',
      );
    }
    return value;
  }
}
