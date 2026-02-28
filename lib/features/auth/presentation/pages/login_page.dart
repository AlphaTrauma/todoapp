import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../presentation/controller/login_cubit.dart';
import '../../presentation/controller/state/login_state.dart';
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
      context.read<LoginCubit>().submit();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(S.of(context).loginTitle)),
      body: BlocListener<LoginCubit, LoginState>(
        listener: (context, state) {
          state.whenOrNull(
            failure: (message, _, __) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(message)),
              );
            },
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                EmailField(
                  onChanged: (v) => context.read<LoginCubit>().emailChanged(v),
                ),
                const SizedBox(height: 16),
                PasswordField(
                  onChanged: (v) =>
                      context.read<LoginCubit>().passwordChanged(v),
                ),
                const SizedBox(height: 24),
                BlocBuilder<LoginCubit, LoginState>(
                  builder: (context, state) {
                    final isLoading = state.maybeWhen(
                      loading: (_, __) => true,
                      orElse: () => false,
                    );

                    return ElevatedButton(
                      onPressed: isLoading ? null : _submit,
                      child: isLoading
                          ? const CircularProgressIndicator()
                          : Text(S.of(context).loginButton),
                    );
                  },
                ),
                TextButton(
                  onPressed: () {
                    context.go(
                        '${AppRoutes.login.routePath}${AppRoutes.login.register.relativePath}');
                  },
                  child: Text(S.of(context).createAccount),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
