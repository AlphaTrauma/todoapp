import 'package:go_router/go_router.dart'; 
import './routes/app_routes.dart';
import './routes/auth_redirect.dart';
import './refresh_stream.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todoapp/features/auth/presentation/controller/auth_form_cubit.dart'; 
import 'package:todoapp/features/auth/domain/repositories/auth_repository.dart';
import 'package:todoapp/features/auth/presentation/controller/auth_cubit.dart';

import '../features/auth/presentation/pages/login_page.dart';
import '../features/auth/presentation/pages/register_page.dart';
import '../features/todo/presentation/todo_list.dart';

class AppRouter {
  AppRouter(this._authCubit);

  final AuthCubit _authCubit;

  late final GoRouter router = GoRouter(
    initialLocation: AppRoutes.home.fullPath,
    refreshListenable: RefreshStream(_authCubit.stream),
    redirect: (context, state) => AuthRedirect.call(state, _authCubit.state),
    routes: [
      GoRoute(
        path: AppRoutes.todoList.routePath,
        name: AppRoutes.todoList.routeName,
        builder: (context, state) => const TodoPage(),
      ),
      GoRoute(
        path: AppRoutes.login.routePath,
        name: AppRoutes.login.routeName,
        builder: (context, state) {
          return BlocProvider(
            create: (_) => AuthFormCubit(
              context.read<AuthRepository>(),
              AuthFormMode.login,
            ),
            child: const LoginPage(),
          );
        },
        routes: [
          GoRoute(
            path: AppRoutes.login.register.relativePath,
            name: AppRoutes.login.register.fullName,
            builder: (context, state) {
              return BlocProvider(
                create: (_) => AuthFormCubit(
                  context.read<AuthRepository>(),
                  AuthFormMode.register,
                ),
                child: const RegisterPage(),
              );
            },
          ),
        ],
      ),
    ],
  );
}