import "package:auth_app/utilis/mylist_task.dart";
import "package:auth_app/utilis/todo_tile.dart";
import "package:flutter/material.dart";
import "package:auth_app/utilis/task_dialog.dart";

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List taskList = myList;

  // final TextEditingController taskText = TextEditingController();

  void checkTaskCompleted(bool? value, int index) {
    setState(() {
      taskList[index][1] = !taskList[index][1];
    });
  }

  void addNewTask() {
    showDialog(
      context: context,
      builder: (context) {
        return TodoDialogBox();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 255, 255),
      appBar: AppBar(centerTitle: true, title: Text("TODO APP"), elevation: 10),
      body: ListView.builder(
        itemCount: taskList.length,
        itemBuilder: (context, index) {
          return TodoTile(
            taskText: taskList[index][0],
            isTaskCompleted: taskList[index][1],
            onChanged: (value) => checkTaskCompleted(value, index),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: addNewTask,
        child: Icon(Icons.add),
      ),
    );
  }
}
