import 'package:flutter/material.dart';

import 'random_color.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    print('myapp build');
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const PositionTiles(),
    );
  }
}

class PositionTiles extends StatefulWidget {
  const PositionTiles({Key? key}) : super(key: key);

  @override
  State<PositionTiles> createState() => _PositionTilesState();
}

class _PositionTilesState extends State<PositionTiles> {
  List<Widget> tiles = [];

  @override
  void initState() {
    super.initState();
    tiles = [
      StatelessColorTiles(),
      StatelessColorTiles(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: tiles,
        ),
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(
          Icons.sentiment_very_satisfied,
        ),
        onPressed: swapTiles,
      ),
    );
  }

  void swapTiles() {
    setState(() {
      tiles.insert(1, tiles.removeAt(0));
    });
  }
}

///色块widget是无状态的
class StatelessColorTiles extends StatelessWidget {
//色值保存在本身控件中
  Color myColor = generateRandomColor();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      width: 100,
      color: myColor,
    );
  }
}
