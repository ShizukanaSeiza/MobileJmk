import 'package:flutter/material.dart';

class List2 extends StatelessWidget {
  const List2({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> mhs = [
      {"nama": "Mawar", "usia": 15},
      {"nama": "Melati", "usia": 18},
      {"nama": "Anggrek", "usia": 15},
      {"nama": "Kamboja", "usia": 17},
      {"nama": "Lily", "usia": 16},
      {"nama": "Ujang", "usia": 17},
    ];
    return Scaffold(
      appBar: AppBar(title: Text("Latihan Layout")),
      body: ListView.builder(
        itemCount: mhs.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              decoration: BoxDecoration(
                color: mhs[index]["usia"] <= 16 ? Colors.red : Colors.yellow,
              ),
              child: ListTile(
                title: Text(mhs[index]["nama"]),
                subtitle: Text(mhs[index]["usia"].toString()),
              ),
            ),
          );
        },
      ),
    );
  }
}
