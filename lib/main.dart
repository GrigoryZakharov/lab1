import 'package:flutter/material.dart';
import 'package:flutter_labs/lab3.dart';
import 'package:flutter_labs/lab5.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Labs',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      
      /* Лаба 1
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Захаров Григорий Павлович, Моаисбд-31'),
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
        ),
        body: const Center(
          child: Text(
            'Привет, Flutter!',
            style: TextStyle(fontSize: 24),
          ),
        ),
      
      ),  */  
      //home: const Lab3Screen(), // <-- Лаба 3
      home: const Lab5Screen(), // <-- Лаба 5
    );
  }
}