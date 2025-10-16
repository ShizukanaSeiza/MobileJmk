import 'package:flutter/material.dart';
import 'package:project_abalabal/latihan/List1.dart';
import 'package:project_abalabal/latihan/List2.dart';
import 'package:project_abalabal/latihan/pages1.dart';
import 'package:project_abalabal/latihan/pages2.dart';
import 'package:project_abalabal/latihan/state_1.dart';
import 'package:project_abalabal/latihan/text_box.dart';
import 'package:project_abalabal/quiz/quiz1.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: TextBoxPage(),
    );
  }
}
