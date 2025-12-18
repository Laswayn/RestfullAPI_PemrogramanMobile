import 'package:flutter/material.dart';
import 'simple_screen.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CRUD Mahasiswa',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const SimpleScreen(),
    );
  }
}