import 'package:cloud_firestore/cloud_firestore.dart';
import '../domain/todo_item.dart';

class TodoRepository {
  final FirebaseFirestore _firestore;

  TodoRepository({
    FirebaseFirestore? firestore,
  }) : _firestore = firestore ?? FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> _todosRef(String uid) {
    return _firestore.collection('users').doc(uid).collection('todos');
  }

  Stream<List<TodoItem>> todosStream(String uid) {
    return _todosRef(uid)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs.map((doc) {
            final data = doc.data();
            data['id'] = doc.id;
            return TodoItem.fromJson(data);
          }).toList(),
        );
  }

  Future<void> addTodo(String uid, TodoItem todo) {
    return _todosRef(uid).doc(todo.id).set(todo.toJson());
  }

  Future<void> updateTodo(String uid, TodoItem todo) {
    return _todosRef(uid).doc(todo.id).update(todo.toJson());
  }

  Future<void> deleteTodo(String uid, String id) {
    return _todosRef(uid).doc(id).delete();
  }
}
