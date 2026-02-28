import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/todo_item.dart';
import '../../data/todo_repository.dart';
import 'todo_state.dart';

class TodoCubit extends Cubit<TodoState> {
  final TodoRepository _repository;
  Stream<List<TodoItem>>? _todosStreamSub;

  TodoCubit(this._repository) : super(const TodoState.initial());

  void loadTodos() {
    emit(const TodoState.loading());
    _todosStreamSub = _repository.todosStream();
    _todosStreamSub!.listen((todos) {
      emit(TodoState.success(todos));
    }, onError: (error) {
      emit(TodoState.failure(error.toString()));
    });
  }

  Future<void> addTodo(String title) async {
    final id = DateTime.now().millisecondsSinceEpoch.toString();
    final todo = TodoItem(id: id, title: title);
    await _repository.addTodo(todo);
  }

  Future<void> toggleTodo(TodoItem todo) async {
    final updated = todo.copyWith(completed: !todo.completed);
    await _repository.updateTodo(updated);
  }

  Future<void> deleteTodo(String id) async {
    await _repository.deleteTodo(id);
  }

  @override
  Future<void> close() {
    return super.close();
  }
}