import 'package:firebase_auth/firebase_auth.dart' as fb;
import '../../domain/entities/app_user.dart';

extension AppUserMapper on fb.User {
  AppUser toDomain() => AppUser(
        id: uid,
        email: email,
      );
}
