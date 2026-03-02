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
  String get logout => 'Выйти из аккаунта';

  @override
  String get confirmLogout => 'Подтверждение выхода';

  @override
  String get confirmationLogoutText => 'Вы уверены, что хотите выйти?';

  @override
  String get user => 'Пользователь';

  @override
  String get registerButton => 'Зарегистрироваться';

  @override
  String get unknown => 'Неизвестный пользователь';

  @override
  String get emailRequired => 'Email обязателен';

  @override
  String get invalidEmail => 'Некорректный email';

  @override
  String get passwordRequired => 'Пароль обязателен';

  @override
  String get passwordMinLength => 'Минимум 6 символов';

  @override
  String get todoListTitle => 'Список задач';

  @override
  String get enterTodo => 'Добавить задачу';

  @override
  String get notAuthenticated => 'Пользователь не авторизован';

  @override
  String get editTodo => 'Редактирование задачи';

  @override
  String get enterNewTitle => 'Введите новый заголовок';

  @override
  String get enterTitle => 'Введите заголовок';

  @override
  String get enterText => 'Введите текст';

  @override
  String get cancel => 'Отмена';

  @override
  String get save => 'Сохранить';

  @override
  String get wait => 'Подождите...';

  @override
  String get errorInvalidCredentials => 'Некорректный логин или пароль';

  @override
  String get errorEmailAlreadyInUse => 'Электронная почта уже используется';

  @override
  String get errorWeakPassword => 'Пароль слишком слабый';

  @override
  String get errorInvalidEmail => 'Некорректная электронная почта';

  @override
  String get errorUnknown => 'Произошла неизвестная ошибка';

  @override
  String get errorTodoLoad => 'Ошибка загрузки списка задач';

  @override
  String get errorTodoWrite => 'Ошибка обновления задачи';

  @override
  String get retry => 'Перезагрузить';

  @override
  String get emptyTodoList => 'Лист задач пуст';
}
