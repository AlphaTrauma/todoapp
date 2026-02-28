import 'package:flutter/widgets.dart';
import 'package:todoapp/l10n/app_localizations.dart';

class PasswordValidator {
  static String? validate(BuildContext context, String? value) {
    final s = S.of(context);

    if (value == null || value.isEmpty) {
      return s.passwordRequired;
    }

    if (value.length < 6) {
      return s.passwordMinLength;
    }

    return null;
  }
}
