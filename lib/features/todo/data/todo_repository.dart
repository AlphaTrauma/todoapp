import 'package:cloud_firestore/cloud_firestore.dart';
import '../domain/todo_item.dart';

class TodoRepository {
  final FirebaseFirestore _firestore;

  TodoRepository({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> get _todos =>
      _firestore.collection('todos');

  Stream<List<TodoItem>> todosStream() {
    return _todos.snapshots().map((snapshot) =>
        snapshot.docs.map((doc) => TodoItem.fromJson(doc.data()..['id'] = doc.id)).toList());
  }

  Future<void> addTodo(TodoItem todo) =>
      _todos.doc(todo.id).set(todo.toJson());

  Future<void> updateTodo(TodoItem todo) =>
      _todos.doc(todo.id).update(todo.toJson());

  Future<void> deleteTodo(String id) =>
      _todos.doc(id).delete();
}