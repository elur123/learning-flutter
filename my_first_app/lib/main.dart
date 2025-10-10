import 'package:flutter/material.dart';
import 'package:my_first_app/screens/todo-details.dart';
import 'package:my_first_app/screens/todo.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const TodoScrren(),
        '/todo-details': (context) => const TodoDetailsScreen(),
      },
    );
  }
}
