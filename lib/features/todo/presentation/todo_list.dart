import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todoapp/features/todo/data/todo_repository.dart';
import './controller/todo_cubit.dart';
import './controller/todo_state.dart';
import 'package:todoapp/features/auth/presentation/controller/auth_cubit.dart';
import 'package:todoapp/features/auth/presentation/controller/state/auth_state.dart';
import 'package:todoapp/l10n/app_localizations.dart';
import '../domain/todo_item.dart';
import './widgets/todo_list_item.dart';
import './widgets/todo_drawer.dart';

class TodoPage extends StatelessWidget {
  const TodoPage({super.key});

  @override
  Widget build(BuildContext context) {
    final authState = context.watch<AuthCubit>().state; 
    return authState.maybeWhen(
      authenticated: (user) => BlocProvider(
        create: (_) {
          final cubit = TodoCubit(context.read<TodoRepository>());
          cubit.bindToUser(user.uid);
          return cubit;
        },
        child: const _TodoView(),
      ),
      orElse: () => Center(child: Text(S.of(context).wait)),
    );
  }
}

class _TodoView extends StatefulWidget {
  const _TodoView({super.key});

  @override
  State<_TodoView> createState() => _TodoViewState();
}

class _TodoViewState extends State<_TodoView> {
  Future<void> _showAddDialog() async {
    final titleController = TextEditingController();
    final textController = TextEditingController();

    final result = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(S.of(context).enterTodo),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: titleController,
                  decoration: InputDecoration(
                    hintText: S.of(context).enterTitle,
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: textController,
                  decoration: InputDecoration(
                    hintText: S.of(context).enterText,
                  ),
                  maxLines: 3,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: Text(S.of(context).cancel),
            ),
            TextButton(
              onPressed: () {
                final title = titleController.text.trim();

                if (title.isEmpty) return;

                Navigator.of(context).pop(true);
              },
              child: Text(S.of(context).save),
            ),
          ],
        );
      },
    );

    if (result == true) {
      final title = titleController.text.trim();
      final text = textController.text.trim();

      context.read<TodoCubit>().addTodo(title, text);
    }
  }

  Future<void> _showEditDialog(
    TodoItem todo,
  ) async {
    final titleController = TextEditingController(
      text: todo.title,
    );

    final textController = TextEditingController(
      text: todo.text,
    );

    final result = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(
            S.of(context).editTodo,
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: titleController,
                  autofocus: true,
                  decoration: InputDecoration(
                    hintText: S.of(context).enterNewTitle,
                  ),
                ),
                const SizedBox(
                  height: 12,
                ),
                TextField(
                  controller: textController,
                  decoration: InputDecoration(
                    hintText: S.of(context).enterText,
                  ),
                  maxLines: 3,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: Text(S.of(context).cancel),
            ),
            TextButton(
              onPressed: () {
                final title = titleController.text.trim();

                if (title.isEmpty) {
                  return;
                }

                Navigator.of(context).pop(true);
              },
              child: Text(
                S.of(context).save,
              ),
            ),
          ],
        );
      },
    );

    if (result == true) {
      final newTitle = titleController.text.trim();
      final newText = textController.text.trim();

      context.read<TodoCubit>().editTodo(
            todo,
            newTitle,
            newText,
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(s.todoListTitle)),
      drawer: const TodoDrawer(),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddDialog,
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          Expanded(
            child: BlocBuilder<TodoCubit, TodoState>(
              builder: (context, state) {
                if (!context.read<TodoCubit>().isBound) {
                  return const Center(child: CircularProgressIndicator());
                }
                return state.maybeWhen(
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                  failure: (msg) => Center(child: Text(msg)),
                  success: (todos) => ListView.builder(
                    itemCount: todos.length,
                    itemBuilder: (context, index) {
                      final todo = todos[index];
                      return TodoListItem(
                        todo: todo,
                        onToggle: () =>
                            context.read<TodoCubit>().toggleTodo(todo),
                        onDelete: () =>
                            context.read<TodoCubit>().deleteTodo(todo.id),
                        onEdit: () => _showEditDialog(todo),
                      );
                    },
                  ),
                  orElse: () => const SizedBox(),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
