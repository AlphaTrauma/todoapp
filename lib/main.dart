import 'package:todoapp/features/auth/domain/repositories/auth_repository.dart';
import 'package:todoapp/features/todo/data/todo_repository.dart';
import 'package:todoapp/features/todo/domain/repositories/todo_repository.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'app.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:todoapp/features/auth/data/auth_repository.dart';
import 'package:todoapp/features/auth/presentation/controller/auth_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  final authRepository = FirebaseAuthRepository();
  final todoRepository = FirestoreTodoRepository();

  runApp(
    MultiRepositoryProvider(
      providers: [
        RepositoryProvider<AuthRepository>(
          create: (_) => authRepository,
        ),
        RepositoryProvider<TodoRepository>(
          create: (_) => todoRepository,
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => AuthCubit(authRepository)),
        ],
        child: const App(),
      ),
    ),
  );
}
