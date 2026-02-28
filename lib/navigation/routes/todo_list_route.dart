import 'app_route.dart';

class TodoListRoute extends AppRoute {
  static const _routeName = 'todo';
  static const _routePath = '/';

  TodoListRoute()
      : super(
          routeName: _routeName,
          routePath: _routePath,
        );

  @override
  String get relativePath => routePath;

  @override
  TodoListRoute child({
    required String rootRouteName,
    required String rootRoutePath,
  }) {
    return TodoListRoute();
  }
}
