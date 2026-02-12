import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lmg_todoapp/common/common_widegets.dart';
import 'package:lmg_todoapp/utilies/colors.dart';
import 'package:lmg_todoapp/views/todo_form.dart';

import '../controller/todo_controller.dart';
import 'detailspage.dart';

class TodoList extends StatelessWidget {
  const TodoList({super.key});

  @override
  Widget build(BuildContext context) {
    String formatTime(int seconds) {
      final m = seconds ~/ 60;
      final s = seconds % 60;
      return "${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}";
    }

    final controller = Get.find<TodoController>();
    final TextEditingController searchController = TextEditingController();

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: AppColors.white,
        title: Obx(() {
          final isTyping = controller.searchQuery.value.isNotEmpty;

          return Container(
            height: 50,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: Colors.white, width: 2),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 8,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                8.width,
                Expanded(
                  child: TextField(
                    controller: searchController,
                    onChanged: controller.updateSearch,
                    decoration: InputDecoration(
                      hintText: "Search Task",
                      border: InputBorder.none,
                      hintStyle: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: Colors.black,
                        fontFamily: "Rubik",
                      ),
                    ),
                  ),
                ),
                Icon(Icons.search, color: Colors.black, size: 20),

                AnimatedSwitcher(
                  duration: Duration(milliseconds: 200),
                  child: isTyping
                      ? GestureDetector(
                          key: ValueKey(true),
                          onTap: () {
                            searchController.clear();
                            controller.clearSearch();
                          },
                          child: Icon(Icons.cancel, color: Colors.black),
                        )
                      : SizedBox(key: ValueKey(false)),
                ),
              ],
            ),
          );
        }),
      ),
      body: Obx(() {
        final todos = controller.filteredTodos;

        if (todos.isEmpty) {
          return Center(
            child: Text(
              "Track Your Schedule",
              style: TextStyle(fontFamily: "Rubik2", color: Colors.grey),
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: todos.length,
          itemBuilder: (_, index) {
            final todo = todos[index];

            return InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: () {
                Get.to(() => DetailPage(todo: todo));
              },
              child: Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    8.width,
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            todo.title,
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          4.height,
                          Text(
                            todo.description,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey.shade700,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          10.height,
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: todo.status == "Completed"
                                      ? Colors.green.withOpacity(0.15)
                                      : Colors.orange.withOpacity(0.15),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  todo.status,
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: todo.status == "Completed"
                                        ? Colors.green
                                        : Colors.orange,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              Row(
                                children: [
                                  Icon(
                                    Icons.timer,
                                    size: 16,
                                    color: Colors.black,
                                  ),
                                  4.width,
                                  Text(
                                    formatTime(todo.remainingSeconds),
                                    style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 18),
                      child: IconButton(
                        icon: Icon(
                          Icons.delete,
                          color: Colors.redAccent,
                          size: 20,
                        ),
                        onPressed: () => controller.deleteTodo(index),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }),

      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: SizedBox(
            height: 50,
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.pink,
                foregroundColor: Colors.white,
                elevation: 6,
                shadowColor: Colors.black.withOpacity(0.3),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              onPressed: () {
                Get.bottomSheet(
                  SizedBox(
                    height: MediaQuery.of(context).size.height * 0.92,
                    child: TodoForm(),
                  ),
                  isScrollControlled: true,
                  backgroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(24),
                    ),
                  ),
                );
              },
              child: Text(
                "Add Task",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  fontFamily: "Rubik1",
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
