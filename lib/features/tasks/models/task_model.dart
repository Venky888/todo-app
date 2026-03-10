class TaskModel {
  final String id;
  final String title;
  final bool completed;

  TaskModel({required this.id, required this.title, required this.completed});

  factory TaskModel.fromJson(String id, Map<String, dynamic> json) {
    return TaskModel(
      id: id,
      title: json['title'],
      completed: json['completed'],
    );
  }

  Map<String, dynamic> toJson() {
    return {"title": title, "completed": completed};
  }
}
