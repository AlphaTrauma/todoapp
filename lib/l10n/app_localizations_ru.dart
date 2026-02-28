// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class SRu extends S {
  SRu([String locale = 'ru']) : super(locale);

  @override
  String get loginTitle => 'Вход';

  @override
  String get registerTitle => 'Регистрация';

  @override
  String get email => 'Электронная почта';

  @override
  String get password => 'Пароль';

  @override
  String get createAccount => 'Создать аккаунт';

  @override
  String get loginButton => 'Войти';

  @override
  String get registerButton => 'Зарегистрироваться';

  @override
  String get emailRequired => 'Email обязателен';

  @override
  String get invalidEmail => 'Некорректный email';

  @override
  String get passwordRequired => 'Пароль обязателен';

  @override
  String get passwordMinLength => 'Минимум 6 символов';

  @override
  String get todoListTitle => 'Список дел';

  @override
  String get enterTodo => 'Добавить дело';
}
