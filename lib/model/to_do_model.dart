enum Priority { urgent, normal, low }

class TodoModel {
  TodoModel({
    required this.id,
    required this.text,
    required this.priority,
    this.isDone = false,
  });

  final String id;
  final String text;
  final Priority priority;
  bool isDone;
}
