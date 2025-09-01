import 'package:flutter/material.dart';
import 'package:task_tracker/add_task_screen.dart';
import 'home_screen.dart';
import 'main.dart';

void main() {
  runApp(const TaskApp());
}

class TaskApp extends StatelessWidget {
  const TaskApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Task Tracker",
      theme: ThemeData(primarySwatch: Colors.blue),
      routes: {
        '/': (context) => const HomeScreen(),
        '/add': (context) => const AddTaskScreen(),
      },
    );
  }
}
