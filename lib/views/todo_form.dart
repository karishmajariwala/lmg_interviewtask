import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lmg_todoapp/common/common_widegets.dart';
import 'package:lmg_todoapp/utilies/colors.dart';

import '../controller/todo_controller.dart';
import '../model/todo_model.dart';

class TodoForm extends StatefulWidget {
  final TodoModel? todo;

  const TodoForm({super.key, this.todo});

  @override
  State<TodoForm> createState() => _TodoFormState();
}

class _TodoFormState extends State<TodoForm> {
  final controller = Get.find<TodoController>();

  final titleCtrl = TextEditingController();
  final descCtrl = TextEditingController();

  String selectedStatus = "Pending";

  int minutes = 0;
  int seconds = 0;

  bool get isEdit => widget.todo != null;

  @override
  void initState() {
    super.initState();

    if (isEdit) {
      final t = widget.todo!;
      titleCtrl.text = t.title;
      descCtrl.text = t.description;
      selectedStatus = t.status;
      minutes = t.minutes;
      seconds = t.seconds;
    }
  }

  @override
  void dispose() {
    titleCtrl.dispose();
    descCtrl.dispose();
    super.dispose();
  }

  void saveTask() async {
    if (titleCtrl.text.trim().isEmpty) return;

    final totalSeconds = minutes * 60 + seconds;

    if (isEdit) {
      await controller.updateTodoById(
        widget.todo!.id!,
        title: titleCtrl.text.trim(),
        description: descCtrl.text.trim(),
        minutes: minutes,
        seconds: seconds,
        remainingSeconds: totalSeconds,
        status: selectedStatus,
      );
    } else {
      await controller.addTodo(
        TodoModel(
          title: titleCtrl.text.trim(),
          description: descCtrl.text.trim(),
          minutes: minutes,
          seconds: seconds,
          remainingSeconds: totalSeconds,
          status: selectedStatus,
        ),
      );
    }

    Get.back();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Container(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),

        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          child: Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  alignment: Alignment.center,
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: IconButton(
                        icon: Icon(Icons.arrow_back),
                        onPressed: () => Get.back(),
                      ),
                    ),
                    Text(
                      isEdit ? "Edit Task" : "Add Task",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),

                20.height,
                Text(
                  "Title",
                  style: TextStyle(
                    fontFamily: "Rubik",
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                6.height,
                TextField(
                  controller: titleCtrl,
                  scrollPadding: EdgeInsets.zero,
                  decoration: InputDecoration(
                    hintText: isEdit ? widget.todo!.title : "Enter title",
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Colors.grey, width: 1.5),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Colors.grey, width: 1.5),
                    ),
                  ),
                ),
                15.height,
                Text(
                  "Description",
                  style: TextStyle(
                    fontFamily: "Rubik",
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                6.height,
                TextField(
                  controller: descCtrl,
                  maxLines: 3,
                  scrollPadding: EdgeInsets.zero,
                  decoration: InputDecoration(
                    hintText: isEdit
                        ? widget.todo!.description
                        : "Enter description",
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Colors.grey, width: 1.5),
                    ),

                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Colors.grey, width: 1.5),
                    ),
                  ),
                ),

                15.height,
                Text(
                  "Status",
                  style: TextStyle(
                    fontFamily: "Rubik",
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                10.height,
                DropdownButtonFormField<String>(
                  value: selectedStatus,
                  items: ["Pending", "In-Progress", "Completed"]
                      .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                      .toList(),
                  onChanged: (value) {
                    setState(() {
                      selectedStatus = value!;
                    });
                  },
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Colors.grey, width: 1.5),
                    ),
                  ),
                ),

                20.height,
                Text(
                  "Set Timer",
                  style: TextStyle(
                    fontFamily: "Rubik",
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                10.height,

                Row(
                  children: [
                    Expanded(
                      child: timeSelector(
                        "Minutes",
                        minutes,
                        () => setState(() {
                          if (minutes < 5) minutes++;
                        }),
                        () => setState(() {
                          if (minutes > 0) minutes--;
                        }),
                      ),
                    ),
                    12.width,
                    Expanded(
                      child: timeSelector(
                        "Seconds",
                        seconds,
                        () => setState(() {
                          if (seconds < 59) seconds++;
                        }),
                        () => setState(() {
                          if (seconds > 0) seconds--;
                        }),
                      ),
                    ),
                  ],
                ),

                30.height,
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.grey,
                        ),
                        onPressed: () => Get.back(),
                        child: Text(
                          "Cancel",
                          style: TextStyle(
                            color: Colors.white,
                            fontFamily: "Rubik",
                          ),
                        ),
                      ),
                    ),
                    12.width,
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.pink,
                        ),
                        onPressed: saveTask,
                        child: Text(
                          isEdit ? "Update" : "Save",
                          style: TextStyle(
                            color: Colors.white,
                            fontFamily: "Rubik",
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget timeSelector(
    String label,
    int value,
    VoidCallback inc,
    VoidCallback dec,
  ) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.pink,
              borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
            ),
            child: Center(
              child: Text(
                label,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                  color: Colors.white,
                  fontFamily: "Rubik",
                ),
              ),
            ),
          ),

          Divider(height: 1, thickness: 1),
          Container(
            padding: EdgeInsets.symmetric(vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(12)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(onPressed: dec, icon: Icon(Icons.remove)),
                Text(
                  value.toString().padLeft(2, '0'),
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: AppColors.pink,
                  ),
                ),
                IconButton(onPressed: inc, icon: const Icon(Icons.add)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
