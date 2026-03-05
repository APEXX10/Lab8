import 'package:flutter/material.dart';
import 'package:task_manager/movie.dart';
import 'package:task_manager/reorderable_dismissible.dart';
import 'screens/task_list_screen.dart';

void main() {
  runApp(const TaskManagerApp());
}

class TaskManagerApp extends StatelessWidget {
  const TaskManagerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MovieRankingList',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 238, 19, 26),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const MovieRankingList(),
    );
  }
}
