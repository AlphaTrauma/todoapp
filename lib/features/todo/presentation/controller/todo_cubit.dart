import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todoapp/features/todo/domain/repositories/todo_repository.dart';
import '../../domain/todo_item.dart';
import 'todo_state.dart';

class TodoCubit extends Cubit<TodoState> {
  TodoCubit(this._repository) : super(const TodoState.initial());

  final TodoRepository _repository;
  String? _currentUid;
  StreamSubscription<List<TodoItem>>? _todosSub;

  bool get isBound => _currentUid != null;

  void bindToUser(String uid) {
    if (_currentUid == uid) return;
    _currentUid = uid;
    _todosSub?.cancel();

    emit(const TodoState.loading());
    _todosSub = _repository.todosStream(uid).listen(
          (todos) => emit(TodoState.success(todos)),
          onError: (e) => emit(
            TodoState.failure(e),
          ),
        );
  }

  Future<void> addTodo(String title, String text) async {
    if (_currentUid == null) return;
    final todo = TodoItem(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      text: text,
      createdAt: DateTime.now(),
    );
    await _repository.addTodo(_currentUid!, todo);
  }

  Future<void> editTodo(TodoItem todo, String newTitle, String newText) async {
    if (_currentUid == null) return;
    await _repository.updateTodo(
      _currentUid!,
      todo.copyWith(title: newTitle, text: newText),
    );
  }

  Future<void> toggleTodo(TodoItem todo) async {
    if (_currentUid == null) return;
    await _repository.updateTodo(
      _currentUid!,
      todo.copyWith(completed: !todo.completed),
    );
  }

  Future<void> deleteTodo(String id) async {
    if (_currentUid == null) return;
    await _repository.deleteTodo(_currentUid!, id);
  }

  Future<void> unbind() async {
    _currentUid = null;
    await _todosSub?.cancel();
    emit(const TodoState.initial());
  }

  @override
  Future<void> close() {
    _todosSub?.cancel();
    return super.close();
  }
}
