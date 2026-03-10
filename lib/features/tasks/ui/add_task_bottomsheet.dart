import 'package:flutter/material.dart';
import 'package:todo_app/common/widgets/app_level_widgets.dart';
import 'package:todo_app/core/constants/colors.dart';
import '../bloc/task_bloc.dart';
import '../bloc/task_event.dart';

class AddTaskBottomSheet extends StatefulWidget {
  final String uid;
  final TaskBloc taskBloc;

  const AddTaskBottomSheet({
    super.key,
    required this.uid,
    required this.taskBloc,
  });

  @override
  State<AddTaskBottomSheet> createState() => _AddTaskBottomSheetState();
}

class _AddTaskBottomSheetState extends State<AddTaskBottomSheet> {
  final TextEditingController controller = TextEditingController();

  bool _isValid = false;

  @override
  void initState() {
    super.initState();

    controller.addListener(_validateInput);
  }

  void _validateInput() {
    final text = controller.text.trim();

    setState(() {
      _isValid = text.isNotEmpty;
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void _submit() {
    final text = controller.text.trim();

    if (text.isEmpty) return;

    widget.taskBloc.add(AddTask(widget.uid, text));

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),

      child: Container(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 30),

        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),

        child: Column(
          mainAxisSize: MainAxisSize.min,

          children: [
            Container(
              width: 45,
              height: 5,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(10),
              ),
            ),

            const SizedBox(height: 20),

            Row(
              children: [
                Icon(Icons.task_alt, color: AppColors.primary),

                const SizedBox(width: 8),

                const Text(
                  "Add New Task",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ],
            ),

            const SizedBox(height: 20),

            TextField(
              controller: controller,

              autofocus: true,

              decoration: InputDecoration(
                hintText: "What do you need to do?",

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
                  borderSide: BorderSide(color: AppColors.primary, width: 2),
                ),
              ),
            ),

            const SizedBox(height: 24),

            AppPrimaryButton(
              title: "Add Task",

              onPressed: _isValid ? _submit : null,

              disabledButton: !_isValid,
            ),
          ],
        ),
      ),
    );
  }
}
