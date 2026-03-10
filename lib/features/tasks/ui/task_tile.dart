import 'package:flutter/material.dart';
import 'package:todo_app/common/widgets/app_level_widgets.dart';
import 'package:todo_app/core/constants/colors.dart';
import 'package:todo_app/features/tasks/bloc/task_bloc.dart';
import 'package:todo_app/features/tasks/bloc/task_event.dart';
import 'package:todo_app/features/tasks/models/task_model.dart';

class TaskTile extends StatelessWidget {
  final TaskModel task;
  final String uid;
  final TaskBloc taskBloc;

  const TaskTile({
    super.key,
    required this.task,
    required this.uid,
    required this.taskBloc,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),

      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),

      child: Row(
        children: [
          Checkbox(
            value: task.completed,
            activeColor: AppColors.primary,
            onChanged: (_) {
              taskBloc.add(ToggleTask(uid, task));
            },
          ),

          Expanded(
            child: Text(
              task.title,

              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,

                color: task.completed ? Colors.grey : Colors.black,

                decoration: task.completed ? TextDecoration.lineThrough : null,
              ),
            ),
          ),

          IconButton(
            icon: Icon(Icons.edit_outlined, color: Colors.grey.shade700),
            onPressed: () {
              final controller = TextEditingController(text: task.title);

              bool isValid = controller.text.trim().isNotEmpty;

              showDialog(
                context: context,
                builder: (context) {
                  return StatefulBuilder(
                    builder: (context, setState) {
                      controller.addListener(() {
                        final text = controller.text.trim();

                        setState(() {
                          isValid = text.isNotEmpty;
                        });
                      });

                      return AlertDialog(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),

                        title: Row(
                          children: [
                            Icon(Icons.edit_note, color: AppColors.primary),

                            const SizedBox(width: 8),

                            const Text(
                              "Edit Task",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),

                        content: Column(
                          mainAxisSize: MainAxisSize.min,

                          children: [
                            TextField(
                              controller: controller,

                              decoration: InputDecoration(
                                hintText: "Update your task",

                                filled: true,
                                fillColor: Colors.grey.shade100,

                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 14,
                                ),

                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(14),
                                  borderSide: BorderSide.none,
                                ),

                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(14),
                                  borderSide: BorderSide(
                                    color: AppColors.primary,
                                    width: 2,
                                  ),
                                ),
                              ),
                            ),

                            const SizedBox(height: 20),

                            AppPrimaryButton(
                              title: "Update Task",

                              onPressed: isValid
                                  ? () {
                                      taskBloc.add(
                                        UpdateTask(
                                          uid,
                                          task.id,
                                          controller.text.trim(),
                                          task.completed,
                                        ),
                                      );

                                      Navigator.pop(context);
                                    }
                                  : null,

                              disabledButton: !isValid,
                            ),
                          ],
                        ),
                      );
                    },
                  );
                },
              );
            },
          ),

          IconButton(
            icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
            onPressed: () {
              taskBloc.add(DeleteTask(uid, task.id));
            },
          ),
        ],
      ),
    );
  }
}
