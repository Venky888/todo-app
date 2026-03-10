import 'package:dio/dio.dart';
import 'package:todo_app/common/constants/app_constants.dart';
import 'package:todo_app/features/tasks/models/task_model.dart';

class TaskRepository {
  final Dio dio;

  TaskRepository(this.dio);

  Future<List<TaskModel>> getTasks(String uid) async {
    final response = await dio.get("${AppConstants.baseUrl}/tasks/$uid.json");

    final data = response.data;

    if (data == null) return [];

    List<TaskModel> tasks = [];

    data.forEach((id, value) {
      tasks.add(TaskModel.fromJson(id, value));
    });

    return tasks;
  }

  Future<void> addTask(String uid, String title) async {
    await dio.post(
      "${AppConstants.baseUrl}/tasks/$uid.json",
      data: {"title": title, "completed": false},
    );
  }

  Future<void> deleteTask(String uid, String taskId) async {
    await dio.delete("${AppConstants.baseUrl}/tasks/$uid/$taskId.json");
  }

  Future<void> toggleTask(String uid, TaskModel task) async {
    await dio.patch(
      "${AppConstants.baseUrl}/tasks/$uid/${task.id}.json",
      data: {"title": task.title, "completed": !task.completed},
    );
  }

  Future<void> updateTask(
    String uid,
    String taskId,
    String title,
    bool completed,
  ) async {
    await dio.patch(
      "${AppConstants.baseUrl}/tasks/$uid/$taskId.json",
      data: {"title": title, "completed": completed},
    );
  }
}
