class Todo {
  String title;
  bool isDone;

  Todo({required this.title, this.isDone = false});

  Map<String, dynamic> toMap() {
    return {'title': title, 'isDone': isDone};
  }

  factory Todo.fromMap(Map<String, dynamic> map) {
    return Todo(
      title: (map['title'] ?? '').toString(),
      isDone: map['isDone'] is bool
          ? map['isDone'] as bool
          : (map['isDone']?.toString() == 'true'),
    );
  }
}
