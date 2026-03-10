import 'package:firebase_auth/firebase_auth.dart';
import 'package:todo_app/features/auth/models/user_model.dart';

class AuthRepository {

  final FirebaseAuth firebaseAuth;

  AuthRepository(this.firebaseAuth);

  Future<UserModel> login(
      String email,
      String password,
  ) async {

    final credential =
        await firebaseAuth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );

    final user = credential.user!;

    return UserModel(
      uid: user.uid,
      email: user.email!,
    );
  }

  Future<UserModel> signup(
      String email,
      String password,
  ) async {

    final credential =
        await firebaseAuth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    final user = credential.user!;

    return UserModel(
      uid: user.uid,
      email: user.email!,
    );
  }

  Future<void> logout() async {

    await firebaseAuth.signOut();
  }
}