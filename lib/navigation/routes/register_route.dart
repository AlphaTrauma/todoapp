import 'app_route.dart';

class RegisterRoute extends AppRoute {
  static const _routeName = 'register';
  static const _routePath = '/register';

  RegisterRoute({
    super.rootRouteName,
    super.rootRoutePath,
  }) : super(
          routeName: _routeName,
          routePath: _routePath,
        );

  RegisterRoute.child({
    required String rootRouteName,
    required String rootRoutePath,
  }) : this(
          rootRouteName: rootRouteName,
          rootRoutePath: rootRoutePath,
        );

  @override
  String get relativePath => routePath;

  @override
  RegisterRoute child({
    required String rootRouteName,
    required String rootRoutePath,
  }) {
    return RegisterRoute(
      rootRouteName: rootRouteName,
      rootRoutePath: rootRoutePath,
    );
  }
}