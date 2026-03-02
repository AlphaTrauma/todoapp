import 'package:todoapp/features/auth/domain/entities/app_user.dart';

abstract class AuthRepository {
  Stream<AppUser?> get user;
  AppUser? get currentUser;

  Future<void> logIn({required String email, required String password});
  Future<void> register({required String email, required String password});
  Future<void> logOut();
}
