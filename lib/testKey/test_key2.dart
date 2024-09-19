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
      //添加了key参数,若不添加则点击按钮色块不会交互
      StatefulColorTiles(
        key: UniqueKey(),
      ),
      StatefulColorTiles(
        key: UniqueKey(),
      ),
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

class StatefulColorTiles extends StatefulWidget {
  const StatefulColorTiles({Key? key}) : super(key: key);

  @override
  State<StatefulColorTiles> createState() => _StatefulColorTilesState();
}

class _StatefulColorTilesState extends State<StatefulColorTiles> {
  ///色值保存在state中
  late Color myColor;

  @override
  void initState() {
    super.initState();
    myColor = generateRandomColor();
  }

  @override
  void didUpdateWidget(covariant oldWidget) {
    // myColor = generateRandomColor();
    print("didUpdateWidget");
    super.didUpdateWidget(oldWidget);
  }

  @override
  Widget build(BuildContext context) {
    print('StatefulColorTiles build');
    return Container(
      height: 100,
      width: 100,
      color: myColor,
    );
  }
}
