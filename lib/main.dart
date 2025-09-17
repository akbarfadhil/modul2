import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'My First App',
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.amber,
          title: const Text('My First App'),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  KotakCustom(
                      warna: Colors.blue, teks: "Kotak 1"), // kotak biru
                  SizedBox(width: 20),
                  KotakCustom(
                      warna: Colors.green, teks: "Kotak 2"), // kotak hijau
                ],
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  KotakCustom(
                      warna: Colors.yellow, teks: "Kotak 3"), // kotak merah
                  SizedBox(width: 20),
                  KotakCustom(
                      warna: Colors.purple, teks: "Kotak 4"), // kotak ungu
                ],
              ),
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton(
          backgroundColor: Colors.amber,
          onPressed: () {},
          child: const Icon(Icons.add),
        ),
      ),
    );
  }
}

class KotakCustom extends StatelessWidget {
  final Color warna;
  final String teks;

  const KotakCustom({super.key, required this.warna, required this.teks});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            color: warna,
            border: Border.all(color: Colors.black, width: 2),
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Icon(
            Icons.favorite,
            color: Colors.red, // ikon hati merah
            size: 40,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          teks,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
