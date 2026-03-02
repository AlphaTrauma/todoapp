import 'package:firebase_auth/firebase_auth.dart' as fb;
import '../domain/entities/app_user.dart';
import '../domain/repositories/auth_repository.dart';
import 'mappers/app_user_mapper.dart';
import 'mappers/auth_exception_mapper.dart';

class FirebaseAuthRepository implements AuthRepository {
  FirebaseAuthRepository({fb.FirebaseAuth? firebaseAuth})
      : _firebaseAuth = firebaseAuth ?? fb.FirebaseAuth.instance;

  final fb.FirebaseAuth _firebaseAuth;

  @override
  Stream<AppUser?> get user =>
      _firebaseAuth.authStateChanges().map((u) => u?.toDomain());

  @override
  AppUser? get currentUser => _firebaseAuth.currentUser?.toDomain();

  @override
  Future<void> logIn({required String email, required String password}) async {
    try {
      await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
    } on fb.FirebaseAuthException catch (e) {
      throw mapFirebaseAuthException(e);
    }
  }

  @override
  Future<void> register(
      {required String email, required String password}) async {
    try {
      await _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
    } on fb.FirebaseAuthException catch (e) {
      throw mapFirebaseAuthException(e);
    }
  }

  @override
  Future<void> logOut() async {
    await _firebaseAuth.signOut();
  }
}
