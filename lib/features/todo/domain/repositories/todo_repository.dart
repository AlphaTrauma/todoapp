import 'package:todoapp/features/todo/domain/todo_item.dart';

abstract class TodoRepository {
  Stream<List<TodoItem>> todosStream(String uid);
  Future<void> addTodo(String uid, TodoItem todo);
  Future<void> updateTodo(String uid, TodoItem todo);
  Future<void> deleteTodo(String uid, String id);
}
