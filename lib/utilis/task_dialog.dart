import "package:auth_app/utilis/mylist_task.dart";
import "package:flutter/material.dart";
import "package:auth_app/utilis/custom_buttons.dart";

class TodoDialogBox extends StatefulWidget {
  TodoDialogBox({super.key});

  @override
  State<TodoDialogBox> createState() => _TodoDialogBoxState();
}

class _TodoDialogBoxState extends State<TodoDialogBox> {
  final TextEditingController taskController = TextEditingController();

  void saveTask() {
    setState(() {
      myList.add(taskController.text);
    });
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.white,
      content: SizedBox(
        height: 120,
        child: Column(
          children: [
            TextField(
              controller: taskController,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                // BoxDecoration:
                hintText: "Enter your task...",
              ),
            ),
            SizedBox(height: 20),
            Row(
              children: [
                CustomButton(
                  title: "Save",
                  onPressed: () {
                    saveTask();
                    Navigator.of(context).pop();
                  },
                ),
                CustomButton(
                  title: "Cancel",
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
