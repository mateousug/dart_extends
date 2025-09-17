import 'dart:convert';

class Task {
  String title;
  String deadline; // YYYY-MM-DD
  String priority; // Alta/Media/Baja
  bool completed;

  Task({
    required this.title,
    required this.deadline,
    required this.priority,
    this.completed = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'deadline': deadline,
      'priority': priority,
      'completed': completed,
    };
  }

  factory Task.fromMap(Map<String, dynamic> map) {
    return Task(
      title: map['title'] as String,
      deadline: map['deadline'] as String,
      priority: map['priority'] as String,
      completed: map['completed'] as bool,
    );
  }

  static String encode(List<Task> tasks) => json.encode(
        tasks.map<Map<String, dynamic>>((t) => t.toMap()).toList(),
      );

  static List<Task> decode(String tasks) =>
      (json.decode(tasks) as List<dynamic>)
          .map<Task>((item) => Task.fromMap(item as Map<String, dynamic>))
          .toList();
}