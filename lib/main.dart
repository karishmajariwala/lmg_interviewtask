import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lmg_todoapp/controller/todo_controller.dart';
import 'package:lmg_todoapp/views/todo_list.dart';

import 'controller/todo_controller.dart';
import 'database/todo_database.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await DatabaseHelper.instance.database;

  Get.put(TodoController()); // 👈 PUT HERE ONLY ONCE

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      home: const TodoList(),
    );
  }
}
