import 'package:firebase_auth/firebase_auth.dart';
import '../../domain/exceptions/auth_exception.dart';

AuthException mapFirebaseAuthException(FirebaseAuthException e) {
  return switch (e.code) {
    'user-not-found' ||
    'wrong-password' ||
    'invalid-credential' =>
      const InvalidCredentialsException(),
    'email-already-in-use' => const EmailAlreadyInUseException(),
    'weak-password' => const WeakPasswordException(),
    'invalid-email' => const InvalidEmailException(),
    _ => UnknownAuthException(e.message),
  };
}
