import 'package:flutter/material.dart';
import 'border2.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '边框动画示例',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('边框动画示例'),
      ),
      body: Center(
        child: RectBorderProgress(
          duration: const Duration(seconds: 2),
          borderColor: Colors.blue,
          borderWidth: 2.0,
          borderRadius: 8.0,
          child: Container(
            width: 200,
            height: 200,
            decoration: BoxDecoration(
              // color: Colors.cyan,
              // borderRadius: BorderRadius.circular(12.0),
            ),
            child: const Center(
              child: Text(
                '动态边框示例',
                style: TextStyle(fontSize: 16),
              ),
            ),
          ),
        ),
      ),
    );
  }
}