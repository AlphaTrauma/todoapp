import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todoapp/features/auth/presentation/controller/auth_cubit.dart';
import 'package:todoapp/features/auth/presentation/controller/state/auth_state.dart';
import 'package:todoapp/l10n/app_localizations.dart';

class TodoDrawer extends StatelessWidget {
  const TodoDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: BlocBuilder<AuthCubit, AuthState>(
          builder: (context, state) {
            final s = S.of(context);
            return state.maybeWhen(
              authenticated: (user) {
                final email = user.email ?? s.unknown;

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    UserAccountsDrawerHeader(
                      accountEmail: Text(email),
                      accountName: Text(s.user),
                    ),
                    ListTile(
                      leading: const Icon(Icons.logout),
                      title: Text(s.logout),
                      onTap: () => _confirmLogout(context),
                    ),
                  ],
                );
              },
              orElse: () => const SizedBox(),
            );
          },
        ),
      ),
    );
  }

  Future<void> _confirmLogout(
    BuildContext context,
  ) async {
    final s = S.of(context);
    final navigator = Navigator.of(context);
    final authCubit = context.read<AuthCubit>(); 
    final result = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(s.confirmLogout),
          content: Text(s.confirmationLogoutText),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: Text(s.cancel),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: Text(s.logout),
            ),
          ],
        );
      },
    );

    if (result == true) {
      navigator.pop();
      authCubit.logOut();
    }
  }
}
