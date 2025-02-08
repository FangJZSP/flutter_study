import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_study/stack_item_carousel/stacked_item_carousel.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: StackPage(),
    );
  }
}

class StackPage extends StatefulWidget {
  const StackPage({super.key});

  @override
  State<StackPage> createState() => _StackPageState();
}

class _StackPageState extends State<StackPage> {
  final List<Widget> _items = [];

  @override
  void initState() {
    super.initState();
    initItems();
  }

  initItems() {
    _items.add(starAvatar());
    _items.add(starAvatar());
    _items.add(starAvatar());
    _items.add(starAvatar());
    _items.add(starAvatar());
  }

  Widget starAvatar() {
    // 创建一个 Random 实例
    final random = Random();

    // 随机生成 RGB 值
    final r = random.nextInt(256); // 红色分量
    final g = random.nextInt(256); // 绿色分量
    final b = random.nextInt(256); // 蓝色分量

    // 创建随机颜色
    final randomColor = Color.fromRGBO(r, g, b, 1.0);

    return Container(
      height: 109,
      width: 109,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: randomColor, // 使用随机生成的颜色
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
          child: StackedItemCarousel(
            items: _items,
            initItemIndex: 0,
            stackMaxCount: 1,
            noncentralScale: 0.86,
            noncentralOpacity: 0.7,
            // needStackMax: false,
            horizontalSpaceBetweenItems: 40,
            onPageChanged: (int index) {},
            decorateCenter: null,
          ),
        ),
      ],
    );
  }
}
