import 'package:firebase_auth/firebase_auth.dart';

abstract final class AuthError {
  /// Ubah error apa pun (terutama FirebaseAuthException) jadi teks yang
  /// bisa ditampilkan ke user.
  static String message(Object error) {
    if (error is FirebaseAuthException) return _fromCode(error.code);
    return 'Something went wrong. Please try again.';
  }

  static String _fromCode(String code) {
    return switch (code) {
      // Register
      'email-already-in-use' => 'This email is already registered.',
      'invalid-email' => 'The email address is not valid.',
      'weak-password' => 'Password is too weak. Use at least 6 characters.',
      'operation-not-allowed' => 'Email/password sign-in is not enabled.',

      // Login
      'user-not-found' ||
      'wrong-password' ||
      'invalid-credential' => 'Incorrect email or password.',
      'user-disabled' => 'This account has been disabled.',
      'account-exists-with-different-credential' =>
        'An account already exists with a different sign-in method.',

      // Umum
      'too-many-requests' => 'Too many attempts. Please try again later.',
      'user-token-expired' => 'Your session has expired. Please log in again.',
      'network-request-failed' =>
        'No internet connection. Check your network and try again.',

      _ => 'Authentication failed ($code).',
    };
  }
}
