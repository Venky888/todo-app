import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:todo_app/common/widgets/gradient_app_bar.dart';
import 'package:todo_app/core/constants/colors.dart';
import 'package:todo_app/features/auth/ui/login_screen.dart';

import 'package:todo_app/features/tasks/bloc/task_bloc.dart';
import 'package:todo_app/features/tasks/bloc/task_event.dart';
import 'package:todo_app/features/tasks/bloc/task_state.dart';
import 'package:todo_app/features/tasks/repository/task_repository.dart';
import 'package:todo_app/features/tasks/ui/add_task_bottomsheet.dart';
import 'package:todo_app/features/tasks/ui/task_tile.dart';

class TaskScreen extends StatefulWidget {
  const TaskScreen({super.key});

  @override
  State<TaskScreen> createState() => _TaskScreenState();
}

class _TaskScreenState extends State<TaskScreen> {
  final uid = FirebaseAuth.instance.currentUser!.uid;

  late final TaskBloc _taskBloc;

  @override
  void initState() {
    super.initState();

    _taskBloc = TaskBloc(taskRepository: GetIt.instance<TaskRepository>());

    _taskBloc.add(LoadTasks(uid));
  }

  @override
  void dispose() {
    _taskBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _taskBloc,

      child: Scaffold(
        appBar: GradientAppBar(
          title: "My Tasks",

          actionIcon: Icons.logout,

          onActionTap: () async {
            await FirebaseAuth.instance.signOut();

            if (!mounted) return;

            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (_) => const LoginScreen()),
              (route) => false,
            );
          },
        ),
        floatingActionButton: FloatingActionButton(
          backgroundColor: AppColors.primary,
          elevation: 4,

          child: const Icon(Icons.add, color: Colors.white),
          onPressed: () {
            showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              ),
              builder: (_) {
                return AddTaskBottomSheet(uid: uid, taskBloc: _taskBloc);
              },
            );
          },
        ),

        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [AppColors.primary.withOpacity(0.15), Colors.white],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),

          child: BlocBuilder<TaskBloc, TaskState>(
            builder: (context, state) {
              if (state is TaskLoading) {
                return const Center(child: CircularProgressIndicator());
              }

              if (state is TaskLoaded) {
                final pendingTasks = state.tasks
                    .where((task) => !task.completed)
                    .toList();

                final completedTasks = state.tasks
                    .where((task) => task.completed)
                    .toList();

                if (state.tasks.isEmpty) {
                  return Center(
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

                        const SizedBox(height: 20),

                        const Text(
                          "No Tasks Yet",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 8),

                        Text(
                          "Tap the + button to add your first task",
                          style: TextStyle(color: Colors.grey.shade600),
                        ),
                      ],
                    ),
                  );
                }

                return ListView(
                  padding: const EdgeInsets.only(top: 20, bottom: 100),

                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 10,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Hello 👋",
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: AppColors.primary,
                            ),
                          ),

                          const SizedBox(height: 4),

                          Text(
                            "${pendingTasks.length} pending • ${completedTasks.length} completed",
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey.shade600,
                            ),
                          ),

                          const SizedBox(height: 20),
                        ],
                      ),
                    ),

                    if (pendingTasks.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 8,
                        ),
                        child: Text(
                          "Pending Tasks",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary,
                          ),
                        ),
                      ),

                    ...pendingTasks.map(
                      (task) =>
                          TaskTile(task: task, uid: uid, taskBloc: _taskBloc),
                    ),

                    const SizedBox(height: 20),

                    if (completedTasks.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 8,
                        ),
                        child: Text(
                          "Completed Tasks",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary,
                          ),
                        ),
                      ),

                    ...completedTasks.map(
                      (task) =>
                          TaskTile(task: task, uid: uid, taskBloc: _taskBloc),
                    ),
                  ],
                );
              }

              if (state is TaskError) {
                return Center(child: Text(state.message));
              }

              return const SizedBox();
            },
          ),
        ),
      ),
    );
  }
}
