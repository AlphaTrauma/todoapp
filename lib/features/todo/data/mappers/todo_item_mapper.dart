import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/todo_item.dart';

extension TodoItemMapper on QueryDocumentSnapshot<Map<String, dynamic>> {
  TodoItem toDomain() {
    final data = this.data();
    data['id'] = id;
    return TodoItem.fromJson(data);
  }
}
