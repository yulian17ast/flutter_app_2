import 'package:flutter/material.dart';

//import 'homework1.dart';
//import 'task1.dart';
//import 'task3.dart';
import 'homework2.dart';
import 'homework4_profile.dart';

void main() {
  String name = 'Yulian';
  double age = 20.5;
  int number = 10;
  List<String> names = ['Yulian', 'apple', 'Dart'];
  print('Name: $name, Age: $age, Number: $number');
  print(age);
  check_Coffee();
  // runApp(const MainApp());
  runApp(const ProfileApp()); // ДЗ: экран профиля
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Scaffold(body: Center(child: Text('Hello World!'))),
    );
  }
}
