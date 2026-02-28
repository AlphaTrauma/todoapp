import 'package:freezed_annotation/freezed_annotation.dart';

part 'register_state.freezed.dart';

@freezed
class RegisterState with _$RegisterState {
  const factory RegisterState.initial({
    @Default('') String email,
    @Default('') String password,
  }) = _Initial;

  const factory RegisterState.loading({
    required String email,
    required String password,
  }) = _Loading;

  const factory RegisterState.success() = _Success;

  const factory RegisterState.failure({
    required String message,
    required String email,
    required String password,
  }) = _Failure;
}