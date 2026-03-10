import 'package:flutter_bloc/flutter_bloc.dart';

import 'task_event.dart';
import 'task_state.dart';
import '../repository/task_repository.dart';

class TaskBloc extends Bloc<TaskEvent, TaskState> {
  final TaskRepository taskRepository;

  TaskBloc({required this.taskRepository}) : super(TaskInitial()) {
    on<LoadTasks>(_loadTasks);
    on<AddTask>(_addTask);
    on<DeleteTask>(_deleteTask);
    on<ToggleTask>(_toggleTask);
    on<UpdateTask>(_updateTask);
  }

  Future<void> _loadTasks(LoadTasks event, Emitter<TaskState> emit) async {
    emit(TaskLoading());

    try {
      final tasks = await taskRepository.getTasks(event.uid);

      emit(TaskLoaded(tasks));
    } catch (e) {
      emit(TaskError(e.toString()));
    }
  }

  Future<void> _addTask(AddTask event, Emitter<TaskState> emit) async {
    await taskRepository.addTask(event.uid, event.title);

    add(LoadTasks(event.uid));
  }

  Future<void> _deleteTask(DeleteTask event, Emitter<TaskState> emit) async {
    await taskRepository.deleteTask(event.uid, event.taskId);

    add(LoadTasks(event.uid));
  }

  Future<void> _toggleTask(ToggleTask event, Emitter<TaskState> emit) async {
    await taskRepository.toggleTask(event.uid, event.task);

    add(LoadTasks(event.uid));
  }

  Future<void> _updateTask(UpdateTask event, Emitter<TaskState> emit) async {
    await taskRepository.updateTask(
      event.uid,
      event.taskId,
      event.title,
      event.completed,
    );
    add(LoadTasks(event.uid));
  }
}
