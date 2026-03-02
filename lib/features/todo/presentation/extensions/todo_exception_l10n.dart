import 'package:flutter/material.dart';
import 'package:todoapp/features/todo/domain/exceptions/todo_exceptions.dart';
import 'package:todoapp/l10n/app_localizations.dart';

extension TodoExceptionL10n on TodoException {
  String toLocalizedMessage(BuildContext context) {
    final s = S.of(context);
    return switch (this) {
      TodoLoadException() => s.errorTodoLoad,
      TodoWriteException() => s.errorTodoWrite,
    };
  }
}
