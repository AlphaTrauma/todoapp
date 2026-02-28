import 'package:bloc/bloc.dart';
import '../../data/auth_repository.dart';
import './state/register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  RegisterCubit(this._authRepository) : super(const RegisterState.initial());

  final AuthRepository _authRepository;

  void emailChanged(String value) {
    state.maybeWhen(
      initial: (email, password) =>
          emit(RegisterState.initial(email: value, password: password)),
      failure: (message, email, password) =>
          emit(RegisterState.initial(email: value, password: password)),
      orElse: () {},
    );
  }

  void passwordChanged(String value) {
    state.maybeWhen(
      initial: (email, password) =>
          emit(RegisterState.initial(email: email, password: value)),
      failure: (message, email, password) =>
          emit(RegisterState.initial(email: email, password: value)),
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

    emit(RegisterState.loading(email: email, password: password));

    try {
      await _authRepository.register(
        email: email,
        password: password,
      );

      emit(const RegisterState.success());
    } catch (e) {
      emit(RegisterState.failure(
        message: e.toString(),
        email: email,
        password: password,
      ));
    }
  }
}
