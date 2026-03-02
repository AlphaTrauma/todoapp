import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/todo_item.dart';
import '../../data/todo_repository.dart';
import 'todo_state.dart';

class TodoCubit extends Cubit<TodoState> {
  final TodoRepository _repository;
  String? _currentUid;
  StreamSubscription<List<TodoItem>>? _todosSub;

  TodoCubit(this._repository) : super(const TodoState.initial());

  bool get isBound => _currentUid != null;

  void bindToUser(String uid) {
    _currentUid = uid;
    _todosSub?.cancel();

    emit(const TodoState.loading());
    _todosSub = _repository.todosStream(uid).listen(
          (todos) => emit(TodoState.success(todos)),
          onError: (e) => emit(TodoState.failure(e.toString())),
        );
  }

  void loadTodos() {
    _todosSub?.cancel();
    _todosSub = _repository.todosStream(_currentUid!).listen(
          (todos) => emit(TodoState.success(todos)),
          onError: (e) => emit(TodoState.failure(e.toString())),
        );
  }

  Future<void> addTodo(String title, String text) async {
    final id = DateTime.now().millisecondsSinceEpoch.toString();
    final todo =
        TodoItem(id: id, title: title, text: text, createdAt: DateTime.now());
    await _repository.addTodo(_currentUid!, todo);
  }

  Future<void> editTodo(TodoItem todo, String newTitle, String newText) async {
    if (_currentUid == null) return;

    await _repository.updateTodo(
        _currentUid!, todo.copyWith(title: newTitle, text: newText));
  }

  Future<void> toggleTodo(TodoItem todo) async {
    final updated = todo.copyWith(completed: !todo.completed);
    await _repository.updateTodo(_currentUid!, updated);
  }

  Future<void> deleteTodo(String id) async {
    await _repository.deleteTodo(_currentUid!, id);
  }

  Future<void> clear() async {
    _currentUid = null;
    _todosSub?.cancel();
  }

  @override
  Future<void> close() {
    return super.close();
  }
}
