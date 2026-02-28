abstract class AppRoute {
  AppRoute({
    required this.routeName,
    required this.routePath,
    this.rootRouteName,
    this.rootRoutePath,
  });

  final String routeName;
  final String routePath;

  final String? rootRouteName;
  final String? rootRoutePath;

  String get relativePath;

  String get fullPath {
    if (rootRoutePath == null) return routePath;
    return '$rootRoutePath$routePath';
  }

  String get fullName {
    if (rootRouteName == null) return routeName;
    return '${rootRouteName}_$routeName';
  }

  AppRoute child({
    required String rootRouteName,
    required String rootRoutePath,
  });
}