import 'package:todo_app/features/tasks/models/task_model.dart';

abstract class TaskEvent {}

class LoadTasks extends TaskEvent {
  final String uid;

  LoadTasks(this.uid);
}

class AddTask extends TaskEvent {
  final String uid;
  final String title;

  AddTask(this.uid, this.title);
}

class DeleteTask extends TaskEvent {
  final String uid;
  final String taskId;

  DeleteTask(this.uid, this.taskId);
}

class ToggleTask extends TaskEvent {
  final String uid;
  final TaskModel task;

  ToggleTask(this.uid, this.task);
}
class UpdateTask extends TaskEvent {

  final String uid;
  final String taskId;
  final String title;
  final bool completed;

  UpdateTask(
    this.uid,
    this.taskId,
    this.title,
    this.completed,
  );
}
