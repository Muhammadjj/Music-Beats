part of 'extension.dart';

/// Extension methods for handling Firebase Authentication exceptions
extension FirebaseAuthExceptionExt on FirebaseAuthException {
  ///! Get error message for login operations
  String getLoginErrorMessage() {
    switch (code) {
      case 'user-not-found':
        return 'No account found with this email address.';
      case 'wrong-password':
        return 'Incorrect password. Please try again.';
      case 'invalid-email':
        return 'The email address is badly formatted.';
      case 'user-disabled':
        return 'This user account has been disabled.';
      case 'too-many-requests':
        return 'Too many failed login attempts. Please try again later.';
      default:
        return 'Authentication failed: $message';
    }
  }

  ///! Get error message for Google Sign-In operations
  String getGoogleAuthErrorMessage() {
    switch (code) {
      case 'account-exists-with-different-credential':
        return 'An account already exists with this email using a different sign-in method.';
      case 'invalid-credential':
        return 'The credential is malformed or has expired.';
      case 'operation-not-allowed':
        return 'Google Sign-In is not enabled.';
      case 'user-disabled':
        return 'This user account has been disabled.';
      case 'user-not-found':
        return 'No account found with this email.';
      case 'wrong-password':
        return 'Invalid password.';
      default:
        return 'Authentication failed: $message';
    }
  }

  ///! Get generic auth error message (works for both login and Google Sign-In)
  String getAuthErrorMessage() {
    switch (code) {
      case 'user-not-found':
        return 'No account found with this email address.';
      case 'wrong-password':
        return 'Incorrect password. Please try again.';
      case 'invalid-email':
        return 'The email address is badly formatted.';
      case 'user-disabled':
        return 'This user account has been disabled.';
      case 'too-many-requests':
        return 'Too many failed login attempts. Please try again later.';
      case 'account-exists-with-different-credential':
        return 'An account already exists with this email using a different sign-in method.';
      case 'invalid-credential':
        return 'The credential is malformed or has expired.';
      case 'operation-not-allowed':
        return 'Operation is not allowed.';
      default:
        return 'Authentication failed: $message';
    }
  }
}
