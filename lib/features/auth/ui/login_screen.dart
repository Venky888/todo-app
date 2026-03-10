import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:todo_app/common/widgets/app_level_widgets.dart';
import 'package:todo_app/common/widgets/app_text_field.dart';
import 'package:todo_app/core/constants/colors.dart';
import 'package:todo_app/features/auth/bloc/auth_bloc.dart';
import 'package:todo_app/features/auth/bloc/auth_event.dart';
import 'package:todo_app/features/auth/bloc/auth_state.dart';
import 'package:todo_app/features/auth/repository/auth_repository.dart';
import 'package:todo_app/features/tasks/ui/task_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  late final AuthBloc _authBloc;

  bool _isLogin = true;
  bool _isFormValid = false;
  

  @override
  void initState() {
    super.initState();

    _authBloc = AuthBloc(authRepository: GetIt.instance<AuthRepository>());

    emailController.addListener(_validateForm);
    passwordController.addListener(_validateForm);
  }

  void _validateForm() {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    setState(() {
      _isFormValid = email.contains('@') && password.length >= 6;
    });
  }

  void _onSubmit() {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    if (_isLogin) {
      _authBloc.add(LoginRequested(email, password));
    } else {
      _authBloc.add(SignupRequested(email, password));
    }
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    _authBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _authBloc,

      child: Scaffold(
        backgroundColor: Colors.white,

        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [AppColors.primary.withOpacity(0.15), Colors.white],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),

          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,

                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),

                  child: Padding(
                    padding: const EdgeInsets.all(24),

                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,

                      children: [
                   
                        Container(
                          height: 90,
                          width: 90,
                          decoration: BoxDecoration(
                            color: AppColors.primary,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.primary.withOpacity(0.3),
                                blurRadius: 15,
                                offset: const Offset(0, 6),
                              ),
                            ],
                          ),
                          child: const Icon(
                            Icons.task_alt,
                            size: 45,
                            color: Colors.white,
                          ),
                        ),

                        const SizedBox(height: 24),

             
                        Text(
                          _isLogin ? "Welcome Back" : "Create Account",
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 8),

                        Text(
                          _isLogin
                              ? "Sign in to continue managing your tasks"
                              : "Join us and start organizing your life",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey.shade600,
                          ),
                        ),

                        const SizedBox(height: 40),

                       
                        Container(
                          padding: const EdgeInsets.all(24),

                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),

                            boxShadow: [
                              BoxShadow(
                                color: Colors.black12,
                                blurRadius: 12,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),

                          child: Column(
                            children: [
                            
                              AppTextField(
                                controller: emailController,
                                hintText: "Email",
                                prefixIcon: Icons.email_outlined,
                              ),

                              const SizedBox(height: 20),

                           
                              AppTextField(
                                controller: passwordController,
                                hintText: "Password",
                                prefixIcon: Icons.lock_outline,
                                isPassword: true,
                              ),

                              const SizedBox(height: 30),

                          
                              BlocConsumer<AuthBloc, AuthState>(
                                listener: (context, state) {
                                  if (state is AuthSuccess) {
                                    Navigator.pushReplacement(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) => const TaskScreen(),
                                      ),
                                    );
                                  }

                                  if (state is AuthError) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(content: Text(state.message)),
                                    );
                                  }
                                },

                                builder: (context, state) {
                                  return AppPrimaryButton(
                                    title: _isLogin ? "Login" : "Signup",
                                    isLoading: state is AuthLoading,
                                    onPressed: _isFormValid ? _onSubmit : null,
                                    disabledButton: !_isFormValid,
                                  );
                                },
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 24),

                   
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,

                          children: [
                            Text(
                              _isLogin
                                  ? "Don't have an account?"
                                  : "Already have an account?",
                            ),

                            TextButton(
                              onPressed: () {
                                setState(() {
                                  _isLogin = !_isLogin;
                                });
                              },
                              child: Text(_isLogin ? "Signup" : "Login"),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
