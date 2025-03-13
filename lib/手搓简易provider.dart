import 'package:flutter/material.dart';

final testNotifierController = TestNotifierController();

/// 控制器
class TestNotifierController extends ChangeNotifier {
  String _value = '0';

  String get value => _value;

  set value(String newValue) {
    if (_value == newValue) return;
    _value = newValue;
    notifyListeners();
  }
}

/// 搭配控制器的provider
class TestNotifierWidget extends StatefulWidget {
  const TestNotifierWidget({super.key, this.controller});

  final TestNotifierController? controller;

  @override
  State<TestNotifierWidget> createState() => _TestNotifierWidgetState();
}

class _TestNotifierWidgetState extends State<TestNotifierWidget> {
  @override
  void initState() {
    ///添加回调 value改变时,自动触发回调内容
    widget.controller?.addListener(_change);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Text(
      widget.controller?.value ?? '初始值为空',
      style: const TextStyle(fontSize: 30.0),
    );
  }

  ///被触发的回调
  void _change() {
    setState(() {});
  }
}

class TestNotifierPage extends StatefulWidget {
  const TestNotifierPage({super.key});

  @override
  State<TestNotifierPage> createState() => _TestNotifierPageState();
}

class _TestNotifierPageState extends State<TestNotifierPage> {
  int count = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ChangeNotifier使用')),
      body: Center(
        child: TestNotifierWidget(controller: testNotifierController),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          testNotifierController.value = '数值变化：${(++count).toString()}';
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

void main() {
  runApp(MaterialApp(builder: (context, child) {
    return const TestNotifierPage();
  }));
}
