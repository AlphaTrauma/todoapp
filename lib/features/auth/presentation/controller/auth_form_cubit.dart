import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:todoapp/features/auth/domain/exceptions/auth_exception.dart';
import '../../domain/repositories/auth_repository.dart';
import 'state/auth_form_state.dart';

enum AuthFormMode { login, register }

class AuthFormCubit extends Cubit<AuthFormState> {
  AuthFormCubit(this._authRepository, this._mode)
      : super(const AuthFormState.initial());

  final AuthRepository _authRepository;
  final AuthFormMode _mode;

  void emailChanged(String value) {
    if (state.isLoading) return;
    emit(AuthFormState.initial(email: value, password: state.password));
  }

  void passwordChanged(String value) {
    if (state.isLoading) return;
    emit(AuthFormState.initial(email: state.email, password: value));
  }

  Future<void> submit() async {
    final email = state.email;
    final password = state.password;

    if (email.isEmpty || password.isEmpty) return;

    emit(AuthFormState.loading(email: email, password: password));

    try {
      await switch (_mode) {
        AuthFormMode.login =>
          _authRepository.logIn(email: email, password: password),
        AuthFormMode.register =>
          _authRepository.register(email: email, password: password),
      };

      emit(const AuthFormState.success());
    } on AuthException catch (e) {
      emit(AuthFormState.failure(
        exception: e,
        email: email,
        password: password,
      ));
    }
  }
}
