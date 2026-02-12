import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lmg_todoapp/common/common_widegets.dart';
import 'package:lmg_todoapp/views/todo_form.dart';

import '../controller/todo_controller.dart';
import '../model/todo_model.dart';
import '../utilies/colors.dart';

class DetailPage extends StatelessWidget {
  final TodoModel todo;

  const DetailPage({super.key, required this.todo});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<TodoController>();

    String formatTime(int seconds) {
      final m = seconds ~/ 60;
      final s = seconds % 60;
      return "${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}";
    }

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: AppColors.white,
        title: const Text(
          "Task Details",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),

      body: Obx(() {
        final current = controller.todos.firstWhere((t) => t.id == todo.id);

        Color statusColor;
        switch (current.status) {
          case "Completed":
            statusColor = Colors.green;
            break;
          case "In-Progress":
            statusColor = Colors.red;
            break;
          case "Pending":
            statusColor = Colors.orange;
            break;
          default:
            statusColor = Colors.grey;
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.pink.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      current.title,
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        fontFamily: "Rubik",
                      ),
                    ),
                    10.height,
                    Text(
                      current.description,
                      style: TextStyle(
                        fontSize: 16,
                        fontFamily: "Rubik",
                        color: Colors.black87,
                      ),
                    ),
                  ],
                ),
              ),

              20.height,
              Row(
                children: [
                  Text(
                    "Status",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      fontFamily: "Rubik",
                    ),
                  ),
                  Spacer(),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                    decoration: BoxDecoration(
                      color: statusColor.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      current.status,
                      style: TextStyle(
                        color: statusColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              30.height,
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(vertical: 24),
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    Text(
                      "Remaining Time",
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 16,
                        fontFamily: "Rubik",
                      ),
                    ),
                    10.height,
                    Text(
                      formatTime(current.remainingSeconds),
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 42,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 2,
                      ),
                    ),
                  ],
                ),
              ),
              30.height,
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _actionButton(
                    color: Colors.green,
                    icon: Icons.play_arrow,
                    onTap: () => controller.startTimer(current),
                  ),
                  16.width,
                  _actionButton(
                    color: Colors.orange,
                    icon: Icons.pause,
                    onTap: () => controller.pauseTimer(current),
                  ),
                  16.width,
                  _actionButton(
                    color: Colors.red,
                    icon: Icons.stop,
                    onTap: () => controller.stopTimer(current),
                  ),
                ],
              ),
              100.height,
            ],
          ),
        );
      }),

      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Obx(() {
        final current = controller.todos.firstWhere((t) => t.id == todo.id);

        return SizedBox(
          width: double.infinity,
          height: 50,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.pink,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                elevation: 6,
              ),
              onPressed: () {
                Get.bottomSheet(
                  SizedBox(
                    height: MediaQuery.of(context).size.height * 0.92,
                    child: TodoForm(todo: current),
                  ),
                  isScrollControlled: true,
                  backgroundColor: Colors.white,
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(24),
                    ),
                  ),
                );
              },
              label: const Text(
                "Edit Task",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  fontFamily: "Rubik",
                ),
              ),
            ),
          ),
        );
      }),
    );
  }

  Widget _actionButton({
    required Color color,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return CircleAvatar(
      radius: 28,
      backgroundColor: color,
      child: IconButton(
        icon: Icon(icon, color: Colors.white, size: 28),
        onPressed: onTap,
      ),
    );
  }
}
