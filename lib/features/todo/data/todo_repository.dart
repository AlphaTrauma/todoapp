import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:todoapp/features/todo/data/mappers/todo_item_mapper.dart';
import 'package:todoapp/features/todo/domain/repositories/todo_repository.dart';
import '../domain/todo_item.dart';
import '../domain/exceptions/todo_exceptions.dart';
import '../data/mappers/todo_exceptions_mapper.dart';

class FirestoreTodoRepository implements TodoRepository {
  FirestoreTodoRepository({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> _todosRef(String uid) =>
      _firestore.collection('users').doc(uid).collection('todos');

  @override
  Stream<List<TodoItem>> todosStream(String uid) {
    return _todosRef(uid)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((s) => s.docs.map((doc) => doc.toDomain()).toList())
        .handleError((e) {
      if (e is FirebaseException) throw mapFirestoreException(e);
      throw const TodoLoadException();
    });
  }

  @override
  Future<void> addTodo(String uid, TodoItem todo) async {
    try {
      await _todosRef(uid).doc(todo.id).set(todo.toJson());
    } on FirebaseException catch (e) {
      throw mapFirestoreException(e);
    }
  }

  @override
  Future<void> updateTodo(String uid, TodoItem todo) async {
    try {
      await _todosRef(uid).doc(todo.id).update(todo.toJson());
    } on FirebaseException catch (e) {
      throw mapFirestoreException(e);
    }
  }

  @override
  Future<void> deleteTodo(String uid, String id) async {
    try {
      await _todosRef(uid).doc(id).delete();
    } on FirebaseException catch (e) {
      throw mapFirestoreException(e);
    }
  }
}
