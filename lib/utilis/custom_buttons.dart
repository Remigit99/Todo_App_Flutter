import "package:flutter/material.dart";

class CustomButton extends StatelessWidget {
  final String title;
  VoidCallback onPressed;

  CustomButton({super.key, required this.title, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      onPressed: onPressed,
      child: Text(title),
    );
  }
  
}
