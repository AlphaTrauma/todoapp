import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/todo_item.dart';

part 'todo_state.freezed.dart';

@freezed
class TodoState with _$TodoState {
  const factory TodoState.initial() = _Initial;
  const factory TodoState.loading() = _Loading;
  const factory TodoState.success(List<TodoItem> todos) = _Success;
  const factory TodoState.failure(String message) = _Failure;
}