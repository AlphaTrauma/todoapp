import 'register_route.dart';
import 'login_route.dart';
import 'home_route.dart';
import 'todo_list_route.dart';

class AppRoutes {
  static final home = HomeRoute();
  static final register = RegisterRoute();
  static final login = LoginRoute();
  static final todoList = TodoListRoute();
}