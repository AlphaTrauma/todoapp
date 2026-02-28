import 'app_route.dart';

class HomeRoute extends AppRoute {
  static const _routeName = 'home';
  static const _routePath = '/';

  HomeRoute()
      : super(
          routeName: _routeName,
          routePath: _routePath,
        );

  @override
  String get relativePath => routePath;

  @override
  HomeRoute child({
    required String rootRouteName,
    required String rootRoutePath,
  }) {
    return HomeRoute();
  }
}