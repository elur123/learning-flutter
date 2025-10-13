import 'package:flutter/widgets.dart';
import 'package:my_first_app/models/todo.dart';

class TodosProvider extends InheritedWidget {
  final List<Todo> todos;
  final void Function(String title) addTodo;
  final void Function(int index, String newTitle) updateTodoTitle;
  final void Function(int index, bool isDone) toggleTodo;
  final void Function(int index) deleteTodo;

  const TodosProvider({
    super.key,
    required super.child,
    required this.todos,
    required this.addTodo,
    required this.updateTodoTitle,
    required this.toggleTodo,
    required this.deleteTodo,
  });

  static TodosProvider of(BuildContext context) {
    final TodosProvider? result = context
        .dependOnInheritedWidgetOfExactType<TodosProvider>();
    assert(result != null, 'No TodosProvider found in context');
    return result!;
  }

  @override
  bool updateShouldNotify(TodosProvider oldWidget) {
    return oldWidget.todos != todos;
  }
}

class TodosState extends StatefulWidget {
  final Widget child;

  const TodosState({super.key, required this.child});

  @override
  State<TodosState> createState() => _TodosState();
}

class _TodosState extends State<TodosState> {
  final List<Todo> _todos = <Todo>[];

  void _addTodo(String title) {
    if (title.trim().isEmpty) return;
    setState(() {
      _todos.add(Todo(title: title.trim()));
    });
  }

  void _updateTodoTitle(int index, String newTitle) {
    if (index < 0 || index >= _todos.length) return;
    setState(() {
      _todos[index].title = newTitle;
    });
  }

  void _toggleTodo(int index, bool isDone) {
    if (index < 0 || index >= _todos.length) return;
    setState(() {
      _todos[index].isDone = isDone;
    });
  }

  void _deleteTodo(int index) {
    if (index < 0 || index >= _todos.length) return;
    setState(() {
      _todos.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return TodosProvider(
      todos: List.unmodifiable(_todos),
      addTodo: _addTodo,
      updateTodoTitle: _updateTodoTitle,
      toggleTodo: _toggleTodo,
      deleteTodo: _deleteTodo,
      child: widget.child,
    );
  }
}
