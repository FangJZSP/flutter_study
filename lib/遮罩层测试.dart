import 'dart:ui';
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: HighlightPage(),
    );
  }
}

class HighlightPage extends StatefulWidget {
  @override
  _HighlightPageState createState() => _HighlightPageState();
}

class _HighlightPageState extends State<HighlightPage> {
  bool shouldHighlight = false;

  @override
  void initState() {
    super.initState();
    // Add your condition check here
    checkConditionAndHighlight();
  }

  void checkConditionAndHighlight() {
    // 假设是基于某种条件判断是否需要高亮
    setState(() {
      shouldHighlight = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: <Widget>[
          // 背景内容
          Center(child: Text('这是背景的内容', style: TextStyle(fontSize: 24.0))),

          // 遮罩层和高亮部分
          if (shouldHighlight) ...[
            BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 2.0, sigmaY: 2.0), // 添加模糊效果
              child: Container(
                color: Colors.grey.withOpacity(0.7), // 灰色遮罩层
              ),
            ),
            Center(
              child: ClipRect(
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 0.0, sigmaY: 0.0), // 不应用模糊
                  child: Container(
                    // 应用透明度和圆角来高亮文本容器
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.7),
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                    width: 200.0,
                    height: 200.0,
                    child: Center(
                      child: Text(
                        '高亮内容',
                        style: TextStyle(fontSize: 24.0),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
