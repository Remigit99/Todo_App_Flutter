import "package:flutter/material.dart";
import "package:auth_app/utilis/custom_buttons.dart";

class TodoDialogBox extends StatelessWidget{

  final TextEditingController taskController = TextEditingController();

   TodoDialogBox({super.key});

  @override
  Widget build(BuildContext context){
    return AlertDialog(
      backgroundColor: Colors.white,
      content: Container(
        height: 120,
        child:Column(
          children:[
            TextField(
              controller: taskController,
              decoration: InputDecoration(
                // BoxDecoration:
              hintText: "Enter your task..."
              ),
            ),
            SizedBox(height: 20),
            Row(
              children:
              [
              CustomButton(title: "Save", onPressed: (){print("${taskController.text}");
              Navigator.of(context).pop();
              },
              ),
              CustomButton(title: "Cancel", onPressed: (){Navigator.of(context).pop();},),
              ],
            ),
          ],
        ),
      ),
    );
  }
}