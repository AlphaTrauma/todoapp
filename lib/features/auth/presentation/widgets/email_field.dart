import 'package:flutter/material.dart';
import '../validation/email_validator.dart';
import 'package:todoapp/l10n/app_localizations.dart';

class EmailField extends StatelessWidget {
  const EmailField({
    super.key,
    required this.onChanged,
  });

  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      keyboardType: TextInputType.emailAddress,
      decoration: InputDecoration(
        labelText: S.of(context).email,
      ),
      validator: (v) => EmailValidator.validate(context, v),
      onChanged: onChanged,
    );
  }
}
