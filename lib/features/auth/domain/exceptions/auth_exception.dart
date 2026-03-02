sealed class AuthException implements Exception {
  const AuthException();
}

class InvalidCredentialsException extends AuthException {
  const InvalidCredentialsException();
}

class EmailAlreadyInUseException extends AuthException {
  const EmailAlreadyInUseException();
}

class WeakPasswordException extends AuthException {
  const WeakPasswordException();
}

class InvalidEmailException extends AuthException {
  const InvalidEmailException();
}

class UnknownAuthException extends AuthException {
  const UnknownAuthException([String? details]);
}
