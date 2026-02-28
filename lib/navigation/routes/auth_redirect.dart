import 'package:go_router/go_router.dart';
import 'package:todoapp/features/auth/presentation/controller/state/auth_state.dart';
import 'app_routes.dart';

class AuthRedirect {
  static String? call(
    GoRouterState state,
    AuthState authState,
  ) {
    final location = state.matchedLocation;

    final loginPath = AppRoutes.login.routePath;
    final registerPath = AppRoutes.login.register.relativePath;
    final homePath = AppRoutes.home.routePath;

    final isLogin = location == loginPath;
    final isRegister =
        location == '$loginPath$registerPath';

    return authState.when(
      unknown: () => null,
      unauthenticated: () {
        if (isLogin || isRegister) return null;
        return loginPath;
      },
      authenticated: (_) {
        if (isLogin || isRegister) {
          return homePath;
        }
        return null;
      },
    );
  }
}