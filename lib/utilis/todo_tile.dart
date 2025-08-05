import "package:flutter/material.dart";

class TodoTile extends StatelessWidget {
  final String taskText;
  final bool isTaskCompleted;
  Function(bool?)? onChanged;

  TodoTile({
    super.key,
    required this.taskText,
    required this.isTaskCompleted,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 12, top: 12, right: 12, bottom: 0),
      child: Container(
        padding: EdgeInsets.all(12),
        margin: EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: Colors.grey,
          borderRadius: BorderRadius.circular(10.0),
        ),
        child: Row(
          children: [
            Checkbox(
              value: isTaskCompleted,
              onChanged: onChanged,
              activeColor: Color.fromRGBO(53, 53, 53, 1),
              checkColor: Color.fromRGBO(255, 255, 255, 1),
            ),
            Text(
              taskText,
              style: TextStyle(
                color: Color.fromRGBO(255, 255, 255, 1),
                decoration: isTaskCompleted
                    ? TextDecoration.lineThrough
                    : TextDecoration.none,
                decorationColor: Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
