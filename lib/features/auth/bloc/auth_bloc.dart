import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'auth_event.dart';
import 'auth_state.dart';
import '../repository/auth_repository.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository authRepository;

  AuthBloc({required this.authRepository}) : super(AuthInitial()) {
    on<LoginRequested>(_login);

    on<SignupRequested>(_signup);

    on<LogoutRequested>(_logout);
  }

  Future<void> _login(LoginRequested event, Emitter<AuthState> emit) async {
    emit(AuthLoading());

    try {

  final user = await authRepository.login(
    event.email,
    event.password,
  );

  emit(AuthSuccess(user));

} on FirebaseAuthException catch (e) {

  String message;

  switch (e.code) {

    case 'user-not-found':
      message = "No account found with this email";
      break;

    case 'wrong-password':
      message = "Incorrect password";
      break;

    case 'invalid-credential':
      message = "Incorrect email or password";
      break;

    case 'invalid-email':
      message = "Invalid email address";
      break;

    case 'email-already-in-use':
      message = "Email already registered";
      break;

    case 'weak-password':
      message = "Password must be at least 6 characters";
      break;

    default:
      message = "Authentication failed. Please try again.";
  }

  emit(AuthError(message));

}  catch (_) {

  emit(AuthError("Something went wrong"));
}
  }

  Future<void> _signup(SignupRequested event, Emitter<AuthState> emit) async {
    emit(AuthLoading());

    try {
      final user = await authRepository.signup(event.email, event.password);

      emit(AuthSuccess(user));
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  Future<void> _logout(LogoutRequested event, Emitter<AuthState> emit) async {
    await authRepository.logout();

    emit(AuthLoggedOut());
  }
}
