import 'app_route.dart';
import 'register_route.dart';

class LoginRoute extends AppRoute {
  static const _routeName = 'login';
  static const _routePath = '/login';

  LoginRoute({
    super.rootRouteName,
    super.rootRoutePath,
  }) : super(
          routeName: _routeName,
          routePath: _routePath,
        );

  @override
  String get relativePath => routePath;

  late final register = RegisterRoute.child(
    rootRouteName: fullName,
    rootRoutePath: fullPath,
  );

  @override
  LoginRoute child({
    required String rootRouteName,
    required String rootRoutePath,
  }) {
    return LoginRoute(
      rootRouteName: rootRouteName,
      rootRoutePath: rootRoutePath,
    );
  }
}