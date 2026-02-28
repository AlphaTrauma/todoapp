import 'package:todoapp/features/todo/data/todo_repository.dart';
import 'package:todoapp/features/todo/presentation/controller/todo_cubit.dart';

import 'app.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:todoapp/features/auth/data/auth_repository.dart';
import 'package:todoapp/features/auth/presentation/controller/auth_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  final authRepository = AuthRepository();
  final todoRepository = TodoRepository();

  runApp(
    MultiRepositoryProvider(
      providers: [
        RepositoryProvider.value(value: authRepository),
        RepositoryProvider.value(value: todoRepository),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => AuthCubit(authRepository)),
          BlocProvider(create: (_) => TodoCubit(todoRepository)),
        ],
        child: const App(),
      ),
    ),
  );
}
