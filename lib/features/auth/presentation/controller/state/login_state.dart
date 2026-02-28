import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_state.freezed.dart';

@freezed
class LoginState with _$LoginState {
  const factory LoginState.initial({
    @Default('') String email,
    @Default('') String password,
  }) = _Initial;

  const factory LoginState.loading({
    required String email,
    required String password,
  }) = _Loading;

  const factory LoginState.success() = _Success;

  const factory LoginState.failure({
    required String message,
    required String email,
    required String password,
  }) = _Failure;
}
