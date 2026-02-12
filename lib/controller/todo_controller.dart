import 'dart:async';

import 'package:get/get.dart';

import '../database/todo_database.dart';
import '../model/todo_model.dart';

class TodoController extends GetxController {
  final todos = <TodoModel>[].obs;
  final searchQuery = ''.obs;

  final Map<int, Timer> _timers = {};

  @override
  void onInit() {
    super.onInit();
    loadTodos();
  }

  void startTimer(TodoModel todo) {
    if (todo.id == null) return;

    final id = todo.id!;

    if (_timers.containsKey(id)) return;
    if (todo.remainingSeconds <= 0) return;

    updateTodoById(id, status: "In-Progress");

    _timers[id] = Timer.periodic(const Duration(seconds: 1), (timer) async {
      final index = todos.indexWhere((t) => t.id == id);
      if (index == -1) {
        timer.cancel();
        return;
      }

      final current = todos[index];

      if (current.remainingSeconds <= 1) {
        timer.cancel();
        _timers.remove(id);

        await updateTodoById(id, remainingSeconds: 0, status: "Completed");
      } else {
        await updateTodoById(
          id,
          remainingSeconds: current.remainingSeconds - 1,
        );
      }
    });
  }

  void stopTimer(TodoModel todo) {
    if (todo.id == null) return;

    final id = todo.id!;

    _timers[id]?.cancel();
    _timers.remove(id);

    final total = todo.minutes * 60 + todo.seconds;

    updateTodoById(id, remainingSeconds: total, status: "Pending");
  }

  void pauseTimer(TodoModel todo) async {
    if (todo.id == null) return;

    final id = todo.id!;

    if (_timers.containsKey(id)) {
      _timers[id]?.cancel();
      _timers.remove(id);

      await updateTodoById(id, status: "Paused");
    }
  }

  Future<void> addTodo(TodoModel todo) async {
    final totalSeconds = todo.minutes * 60 + todo.seconds;

    final newTodo = todo.copyWith(
      remainingSeconds: totalSeconds,
      status: "In-Progress",
    );

    final id = await DatabaseHelper.instance.insertTodo(newTodo);

    final addedTodo = newTodo.copyWith(id: id);

    todos.add(addedTodo);

    startTimer(addedTodo);
  }

  Future<void> updateTodoById(
    int id, {
    String? title,
    String? description,
    int? minutes,
    int? seconds,
    int? remainingSeconds,
    String? status,
  }) async {
    final index = todos.indexWhere((t) => t.id == id);
    if (index == -1) return;

    final updated = todos[index].copyWith(
      title: title,
      description: description,
      minutes: minutes,
      seconds: seconds,
      remainingSeconds: remainingSeconds,
      status: status,
    );

    await DatabaseHelper.instance.updateTodo(updated);

    todos[index] = updated;
  }

  Future<void> loadTodos() async {
    final data = await DatabaseHelper.instance.getTodos();
    todos.assignAll(data);
    for (var todo in todos) {
      if (todo.status == "In-Progress" && todo.remainingSeconds > 0) {
        startTimer(todo);
      }
    }
  }

  Future<void> deleteTodo(int index) async {
    final todo = todos[index];
    if (todo.id != null) {
      _timers[todo.id!]?.cancel();
      _timers.remove(todo.id!);
      await DatabaseHelper.instance.deleteTodo(todo.id!);
    }

    todos.removeAt(index);
  }

  List<TodoModel> get filteredTodos {
    if (searchQuery.value.isEmpty) return todos;
    return todos.where((todo) {
      final query = searchQuery.value.toLowerCase();
      return todo.title.toLowerCase().contains(query) ||
          todo.description.toLowerCase().contains(query);
    }).toList();
  }

  void updateSearch(String value) {
    searchQuery.value = value;
  }

  void clearSearch() {
    searchQuery.value = '';
  }
}
