// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class SEn extends S {
  SEn([String locale = 'en']) : super(locale);

  @override
  String get loginTitle => 'Login';

  @override
  String get registerTitle => 'Register';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get createAccount => 'Create account';

  @override
  String get loginButton => 'Login';

  @override
  String get logout => 'Logout';

  @override
  String get confirmLogout => 'Confirm logout';

  @override
  String get confirmationLogoutText => 'Are you sure you want to logout?';

  @override
  String get user => 'User';

  @override
  String get registerButton => 'Register';

  @override
  String get unknown => 'Unknown';

  @override
  String get emailRequired => 'Email is required';

  @override
  String get invalidEmail => 'Invalid email';

  @override
  String get passwordRequired => 'Password is required';

  @override
  String get passwordMinLength => 'Minimum 6 characters';

  @override
  String get todoListTitle => 'TODO list';

  @override
  String get enterTodo => 'Add TODO';

  @override
  String get notAuthenticated => 'User not authenticated';

  @override
  String get editTodo => 'Edit todo';

  @override
  String get enterNewTitle => 'Enter new title';

  @override
  String get enterTitle => 'Enter todo title';

  @override
  String get enterText => 'Enter todo text';

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get wait => 'Please wait';

  @override
  String get errorInvalidCredentials => 'Invalid credentials';

  @override
  String get errorEmailAlreadyInUse => 'Email already in use';

  @override
  String get errorWeakPassword => 'Password is too weak';

  @override
  String get errorInvalidEmail => 'Invalid email';

  @override
  String get errorUnknown => 'Unknown error';

  @override
  String get errorTodoLoad => 'Todo loading error';

  @override
  String get errorTodoWrite => 'Todo updating error';

  @override
  String get retry => 'Retry';

  @override
  String get emptyTodoList => 'Todo list is empty';
}
