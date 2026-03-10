import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';
import 'package:todo_app/features/auth/bloc/auth_bloc.dart';
import 'package:todo_app/features/auth/repository/auth_repository.dart';

import '../features/tasks/repository/task_repository.dart';
import '../features/tasks/bloc/task_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  //firebase
  sl.registerLazySingleton(() => FirebaseAuth.instance);
  // Register DioClient
  sl.registerLazySingleton(() => Dio());

  //Register Repositories
  sl.registerLazySingleton(() => TaskRepository(sl()));
  sl.registerLazySingleton(() => AuthRepository(sl()));

  // Register blocs herez
  sl.registerLazySingleton(
    () => TaskBloc(taskRepository: sl<TaskRepository>()),
  );
  sl.registerLazySingleton(
    () => AuthBloc(authRepository: sl<AuthRepository>()),
  );
}
