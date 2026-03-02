import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:todoapp/features/auth/domain/entities/app_user.dart';
import 'package:todoapp/features/auth/domain/repositories/auth_repository.dart';
import './state/auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit(this._authRepository) : super(const AuthState.unknown()) {
    _subscription = _authRepository.user.listen(_onUserChanged);
  }

  final AuthRepository _authRepository;
  late final StreamSubscription<AppUser?> _subscription;

  void _onUserChanged(AppUser? user) {
    if (user != null) {
      emit(AuthState.authenticated(user));
    } else {
      emit(const AuthState.unauthenticated());
    }
  }

  Future<void> logOut() async {
    await _authRepository.logOut();
  }

  @override
  Future<void> close() {
    _subscription.cancel();
    return super.close();
  }
}
