import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/exceptions/todo_exceptions.dart';

TodoException mapFirestoreException(FirebaseException e) {
  return switch (e.code) {
    'permission-denied' || 'unauthenticated' => const TodoLoadException(),
    'unavailable' || 'cancelled' => const TodoLoadException(),
    _ => const TodoWriteException(),
  };
}
