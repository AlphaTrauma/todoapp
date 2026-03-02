import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todoapp/features/auth/presentation/controller/auth_form_cubit.dart';
import 'package:todoapp/features/auth/presentation/extensions/auth_exception_l10n.dart';
import '../../presentation/controller/state/auth_form_state.dart';
import '../widgets/email_field.dart';
import '../widgets/password_field.dart';
import 'package:todoapp/navigation/routes/app_routes.dart';
import 'package:go_router/go_router.dart';
import 'package:todoapp/l10n/app_localizations.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();

  void _submit() {
    if (_formKey.currentState!.validate()) {
      context.read<AuthFormCubit>().submit();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(S.of(context).loginTitle)),
      body: BlocConsumer<AuthFormCubit, AuthFormState>(
        listener: (context, state) {
          state.whenOrNull(
            failure: (exception, email, password) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(exception.toLocalizedMessage(context)),
                  backgroundColor: Colors.red,
                ),
              );
            },
          );
        },
        builder: (context, state) {
          final isLoading = state.maybeWhen(
            loading: (_, __) => true,
            orElse: () => false,
          );

          return Padding(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  EmailField(
                    onChanged: (v) =>
                        context.read<AuthFormCubit>().emailChanged(v),
                  ),
                  const SizedBox(height: 16),
                  PasswordField(
                    onChanged: (v) =>
                        context.read<AuthFormCubit>().passwordChanged(v),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: isLoading ? null : _submit,
                    child: isLoading
                        ? const CircularProgressIndicator()
                        : Text(S.of(context).loginButton),
                  ),
                  TextButton(
                    onPressed: () {
                      context.go(
                        '${AppRoutes.login.routePath}${AppRoutes.login.register.relativePath}',
                      );
                    },
                    child: Text(S.of(context).createAccount),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
