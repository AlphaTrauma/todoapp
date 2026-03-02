sealed class TodoException implements Exception {
  const TodoException();
}

class TodoLoadException extends TodoException {
  const TodoLoadException();
}

class TodoWriteException extends TodoException {
  const TodoWriteException();
}