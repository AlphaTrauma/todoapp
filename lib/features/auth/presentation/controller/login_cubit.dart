import 'package:bloc/bloc.dart';
import '../../data/auth_repository.dart';
import './state/login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit(this._authRepository) : super(const LoginState.initial());

  final AuthRepository _authRepository;

  void emailChanged(String value) {
    state.maybeWhen(
      initial: (email, password) =>
          emit(LoginState.initial(email: value, password: password)),
      failure: (message, email, password) =>
          emit(LoginState.initial(email: value, password: password)),
      orElse: () {},
    );
  }

  void passwordChanged(String value) {
    state.maybeWhen(
      initial: (email, password) =>
          emit(LoginState.initial(email: email, password: value)),
      failure: (message, email, password) =>
          emit(LoginState.initial(email: email, password: value)),
      orElse: () {},
    );
  }

  Future<void> submit() async {
    final current = state;

    String email = '';
    String password = '';

    current.when(
      initial: (e, p) {
        email = e;
        password = p;
      },
      loading: (e, p) {
        email = e;
        password = p;
      },
      success: () {},
      failure: (_, e, p) {
        email = e;
        password = p;
      },
    );

    if (email.isEmpty || password.isEmpty) return;

    emit(LoginState.loading(email: email, password: password));

    try {
      await _authRepository.logIn(
        email: email,
        password: password,
      );

      emit(const LoginState.success());
    } catch (e) {
      emit(LoginState.failure(
        message: e.toString(),
        email: email,
        password: password,
      ));
    }
  }
}
