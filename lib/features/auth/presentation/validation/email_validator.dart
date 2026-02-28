import 'package:todoapp/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';

class EmailValidator {
  static String? validate(BuildContext context, String? value) {
    final s = S.of(context);

    if (value == null || value.isEmpty) {
      return s.emailRequired;
    }

    final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');

    if (!emailRegex.hasMatch(value)) {
      return s.invalidEmail;
    }

    return null;
  }
}
