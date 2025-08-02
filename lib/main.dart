import 'package:auth_app/screens/home.dart';
import 'package:flutter/material.dart';
import "package:device_preview/device_preview.dart";

void main() {
  runApp(
    DevicePreview(
      // enabled:!kReleaseMode,
      builder: (context) =>MyApp(),
    ),
    );
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  final List myList = ["Toyota", "Nissan", "Aston Martins", "Royce Rolls"];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
      fontFamily: "Quicksand",
      primarySwatch: Colors.amber,
       useMaterial3: true),
      debugShowCheckedModeBanner: false,
      builder: DevicePreview.appBuilder,
      home: HomeScreen(),
    );
  }
}
