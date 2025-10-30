import 'package:flutter/material.dart';
import 'package:project_abalabal/latihan/List1.dart';
import 'package:project_abalabal/latihan/List2.dart';
import 'package:project_abalabal/latihan/pages1.dart';
import 'package:project_abalabal/latihan/pages2.dart';
import 'package:project_abalabal/latihan/state_1.dart';
import 'package:project_abalabal/latihan/text_box.dart';
import 'package:project_abalabal/quiz/quiz1.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool isDark = false;

  @override
  void initState() {
    // TODO: Implement initState
    super.initState();
    ambilData();
  }

  // Function untuk menyimpan data ke shared preferences
  void simpanData() async {
    final p = await SharedPreferences.getInstance();
    await p.setBool("TemaGelap", isDark);
  }

  void ambilData() async {
    final p = await SharedPreferences.getInstance();
    setState(() {
      isDark = p.getBool("TemaGelap") ?? false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Latihan share preference",
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
      home: Scaffold(
        appBar: AppBar(title: Text("Switch Theme")),
        body: Center(
          child: SwitchListTile(
            title: Text("Tombol Tema"),
            value: isDark,
            onChanged: (bool value) {
              setState(() {
                isDark = value;
              });
              simpanData();
            },
          ),
        ),
      ),
    );
  }
}
