import 'package:flutter/material.dart';
import 'package:todoapp/features/auth/domain/exceptions/auth_exception.dart';
import 'package:todoapp/l10n/app_localizations.dart';

extension AuthExceptionL10n on AuthException {
  String toLocalizedMessage(BuildContext context) {
    final s = S.of(context);
    return switch (this) {
      InvalidCredentialsException() => s.errorInvalidCredentials,
      EmailAlreadyInUseException() => s.errorEmailAlreadyInUse,
      WeakPasswordException() => s.errorWeakPassword,
      InvalidEmailException() => s.errorInvalidEmail,
      UnknownAuthException() => s.errorUnknown,
    };
  }
}
