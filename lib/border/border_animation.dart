import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Border Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const BorderDemo(),
    );
  }
}

class BorderDemo extends StatefulWidget {
  const BorderDemo({super.key});

  @override
  State<BorderDemo> createState() => _BorderDemoState();
}

class _BorderDemoState extends State<BorderDemo>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('动态边框示例'),
      ),
      body: Center(
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return Container(
              width: 200,
              height: 200,
              decoration: const BoxDecoration(),
              child: CustomPaint(
                painter: AnimatedBorderPainter(_controller.value),
                child: Center(
                  child: Container(
                    color: Colors.cyan,
                    width: 100,
                    height: 100,
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class AnimatedBorderPainter extends CustomPainter {
  final double progress;

  AnimatedBorderPainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke;

    final path = Path()
      ..moveTo(0, 0)
      ..lineTo(0, size.height)
      ..lineTo(size.width, size.height)
      ..lineTo(size.width, 0)
      ..close();

    final pathMetrics = path.computeMetrics().first;
    final totalLength = pathMetrics.length;
    final currentLength = totalLength * progress;

    final extractPath = pathMetrics.extractPath(
      0,
      currentLength,
    );

    canvas.drawPath(extractPath, paint);
  }

  @override
  bool shouldRepaint(AnimatedBorderPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}
