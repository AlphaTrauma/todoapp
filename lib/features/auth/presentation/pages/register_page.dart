import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../presentation/controller/register_cubit.dart';
import '../../presentation/controller/state/register_state.dart';
import '../widgets/email_field.dart';
import '../widgets/password_field.dart';
import 'package:todoapp/l10n/app_localizations.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();

  void _submit() {
    if (_formKey.currentState!.validate()) {
      context.read<RegisterCubit>().submit();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Register')),
      body: BlocListener<RegisterCubit, RegisterState>(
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
                  onChanged: (v) =>
                      context.read<RegisterCubit>().emailChanged(v),
                ),
                const SizedBox(height: 16),
                PasswordField(
                  onChanged: (v) =>
                      context.read<RegisterCubit>().passwordChanged(v),
                ),
                const SizedBox(height: 24),
                BlocBuilder<RegisterCubit, RegisterState>(
                  builder: (context, state) {
                    final isLoading = state.maybeWhen(
                      loading: (_, __) => true,
                      orElse: () => false,
                    );

                    return ElevatedButton(
                      onPressed: isLoading ? null : _submit,
                      child: isLoading
                          ? const CircularProgressIndicator()
                          : Text(S.of(context).registerTitle),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
