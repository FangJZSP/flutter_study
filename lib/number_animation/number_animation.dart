import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Number Animation',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const NumberAnimation(),
    );
  }
}

class NumberAnimation extends StatefulWidget {
  const NumberAnimation({Key? key}) : super(key: key);

  @override
  State<NumberAnimation> createState() => _NumberAnimationState();
}

class _NumberAnimationState extends State<NumberAnimation>
    with TickerProviderStateMixin {
  late AnimationController onesController;
  late AnimationController tensController;
  late Animation<double> onesAnimation;
  late Animation<double> tensAnimation;
  int _currentOnes = 0;
  int _currentTens = 0;
  final Random _random = Random();

  @override
  void initState() {
    super.initState();

    // 创建个位数动画控制器
    onesController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    // 创建十位数动画控制器
    tensController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    // 使用曲线使动画从快到慢
    final curve = CurvedAnimation(
      parent: onesController,
      curve: Curves.easeOut,
    );

    final tensCurve = CurvedAnimation(
      parent: tensController,
      curve: Curves.easeOut,
    );

    // 个位数动画
    onesAnimation = Tween<double>(begin: 0, end: 1).animate(curve)
      ..addListener(() {
        setState(() {
          // 生成0-9的随机数
          _currentOnes = _random.nextInt(10);
        });
      });

    // 十位数动画
    tensAnimation = Tween<double>(begin: 0, end: 1).animate(tensCurve)
      ..addListener(() {
        setState(() {
          // 生成1-9的随机数
          _currentTens = _random.nextInt(9) + 1;
        });
      });

    // // 设置动画完成回调
    // _onesController.addStatusListener((status) {
    //   if (status == AnimationStatus.completed) {
    //     // 个位数停在指定数字
    //     setState(() {
    //       _currentOnes = 9;
    //     });
    //   }
    // });
    //
    // _tensController.addStatusListener((status) {
    //   if (status == AnimationStatus.completed) {
    //     // 十位数停在指定数字
    //     setState(() {
    //       _currentTens = 9;
    //     });
    //   }
    // });

    // 启动动画
    onesController.forward();
    tensController.forward();
  }

  @override
  void dispose() {
    onesController.dispose();
    tensController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            '$_currentTens',
            style: const TextStyle(fontSize: 50),
          ),
          Text(
            '$_currentOnes',
            style: const TextStyle(fontSize: 50),
          ),
        ],
      ),
    );
  }
}
