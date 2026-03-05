import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todoapp/features/todo/domain/repositories/todo_repository.dart';
import 'package:todoapp/features/todo/presentation/extensions/todo_exception_l10n.dart';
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
          cubit.bindToUser(user.id);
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
    final todoCubit = context.read<TodoCubit>();
    final titleController = TextEditingController();
    final textController = TextEditingController();

    try {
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

        todoCubit.addTodo(title, text);
      }
    } finally {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        titleController.dispose();
        textController.dispose();
      });
    }
  }

  Future<void> _showEditDialog(TodoItem todo) async {
    final todoCubit = context.read<TodoCubit>();
    final titleController = TextEditingController(text: todo.title);
    final textController = TextEditingController(text: todo.text);

    try {
      final result = await showDialog<bool>(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: Text(S.of(context).editTodo),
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
        todoCubit.editTodo(
          todo,
          titleController.text.trim(),
          textController.text.trim(),
        );
      }
    } finally {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        titleController.dispose();
        textController.dispose();
      });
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
      body: BlocBuilder<TodoCubit, TodoState>(
        builder: (context, state) {
          return state.when(
            initial: () => const Center(child: CircularProgressIndicator()),
            loading: () => const Center(child: CircularProgressIndicator()),
            failure: (exception) => Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(exception.toLocalizedMessage(context)),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => context.read<TodoCubit>().bindToUser(
                          context.read<AuthCubit>().state.maybeWhen(
                                authenticated: (user) => user.id,
                                orElse: () => '',
                              ),
                        ),
                    child: Text(s.retry),
                  ),
                ],
              ),
            ),
            success: (todos) => todos.isEmpty
                ? Center(child: Text(s.emptyTodoList))
                : ListView.builder(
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
          );
        },
      ),
    );
  }
}
