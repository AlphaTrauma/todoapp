import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:todoapp/features/auth/domain/exceptions/auth_exception.dart';

part 'auth_form_state.freezed.dart';

@freezed
class AuthFormState with _$AuthFormState {
  const AuthFormState._();

  const factory AuthFormState.initial({
    @Default('') String email,
    @Default('') String password,
  }) = _Initial;

  const factory AuthFormState.loading({
    required String email,
    required String password,
  }) = _Loading;

  const factory AuthFormState.success() = _Success;

  const factory AuthFormState.failure({
    required AuthException exception,
    required String email,
    required String password,
  }) = _Failure;

  String get email => maybeWhen(
        initial: (e, _) => e,
        loading: (e, _) => e,
        failure: (_, e, __) => e,
        orElse: () => '',
      );

  String get password => maybeWhen(
        initial: (_, p) => p,
        loading: (_, p) => p,
        failure: (_, __, p) => p,
        orElse: () => '',
      );

  bool get isLoading =>
      maybeWhen(loading: (_, __) => true, orElse: () => false);
}
