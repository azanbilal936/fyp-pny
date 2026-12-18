import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';

import '../models/app_user_model.dart';

class AuthController {
  AuthController._();

  static final FirebaseAuth auth = FirebaseAuth.instance;
  static final DatabaseReference usersRef = FirebaseDatabase.instance.ref('users');

  static Stream<User?> authStateChanges() {
    return auth.authStateChanges();
  }

  static Future<void> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final userCredential = await auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    await userCredential.user?.updateDisplayName(name);

    final currentUser = auth.currentUser;
    if (currentUser != null) {
      final userModel = AppUserModel(
        uid: currentUser.uid,
        name: name,
        email: email,
      );
      await usersRef.child(currentUser.uid).set(userModel.toMap());
    }
  }

  static Future<void> login({
    required String email,
    required String password,
  }) async {
    await auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  static Future<void> logout() async {
    await auth.signOut();
  }
}
