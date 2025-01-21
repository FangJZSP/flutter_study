import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Animated Container Rotation'),
        ),
        body: const Center(
          child: AnimatedRotationUI(),
        ),
      ),
    );
  }
}

class AnimatedRotationUI extends StatefulWidget {
  const AnimatedRotationUI({super.key});

  @override
  _AnimatedRotationUIState createState() => _AnimatedRotationUIState();
}

class _AnimatedRotationUIState extends State<AnimatedRotationUI>
    with TickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 1),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _rotate() {
    if (_controller.isAnimating) return;
    _controller.reverse(from: 0.0);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _rotate,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AnimatedBuilder(
            animation: _controller,
            child: Container(
              width: 200.0,
              height: 200.0,
              color: Colors.blue,
              child: const Center(
                child: Text(
                  'Rotate Me',
                  style: TextStyle(color: Colors.white, fontSize: 20),
                ),
              ),
            ),
            builder: (BuildContext context, Widget? child) {
              return Transform.rotate(
                angle: _controller.value * 10000.0 * 3.141592653589793,
                child: child,
              );
            },
          ),
        ],
      ),
    );
  }
}
