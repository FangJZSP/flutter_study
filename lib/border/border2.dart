import 'package:flutter/cupertino.dart';

class RectBorderProgress extends StatefulWidget {
  final Widget child;
  final Duration duration;
  final Color borderColor;
  final double borderWidth;
  final double borderRadius;

  const RectBorderProgress({
    required this.child,
    required this.duration,
    required this.borderColor,
    required this.borderWidth,
    required this.borderRadius,
    super.key,
  });

  @override
  _RectBorderProgressState createState() => _RectBorderProgressState();
}

class _RectBorderProgressState extends State<RectBorderProgress>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    )..forward();
    _controller.addListener(() {
      if (_controller.isCompleted) {
        _controller.reverse();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: BorderProgressPainter(
        progress: _controller,
        borderColor: widget.borderColor,
        borderWidth: widget.borderWidth,
        borderRadius: widget.borderRadius,
      ),
      // child: widget.child,
      child: Container(
        margin: EdgeInsets.all(widget.borderWidth),
        child: widget.child,
      ),
    );
  }
}

class BorderProgressPainter extends CustomPainter {
  final Animation<double> progress;
  final Color borderColor;
  final double borderWidth;
  final double borderRadius;

  BorderProgressPainter({
    required this.progress,
    required this.borderColor,
    required this.borderWidth,
    required this.borderRadius,
  }) : super(repaint: progress);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = borderColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = borderWidth
      ..blendMode = BlendMode.srcOver;

    final rect = Rect.fromLTWH(
      borderWidth / 2,
      borderWidth / 2,
      size.width - borderWidth,
      size.height - borderWidth,
    );

    final path = Path();

    // 从左上角开始，按顺序绘制四条边
    path.moveTo(rect.left + borderRadius, rect.top); // 从左上角开始
    path.lineTo(rect.right - borderRadius, rect.top); // 上边
    path.arcToPoint(
      Offset(rect.right, rect.top + borderRadius),
      radius: Radius.circular(borderRadius),
      clockwise: true,
    );
    path.lineTo(rect.right, rect.bottom - borderRadius); // 右边
    path.arcToPoint(
      Offset(rect.right - borderRadius, rect.bottom),
      radius: Radius.circular(borderRadius),
      clockwise: true,
    );
    path.lineTo(rect.left + borderRadius, rect.bottom); // 下边
    path.arcToPoint(
      Offset(rect.left, rect.bottom - borderRadius),
      radius: Radius.circular(borderRadius),
      clockwise: true,
    );
    path.lineTo(rect.left, rect.top + borderRadius); // 左边
    path.arcToPoint(
      Offset(rect.left + borderRadius, rect.top),
      radius: Radius.circular(borderRadius),
      clockwise: true,
    );

    final totalLength =
        path.computeMetrics().fold(0.0, (sum, metric) => sum + metric.length);
    final progressLength = totalLength * progress.value;

    final progressPath = Path();
    path.computeMetrics().forEach((metric) {
      progressPath.addPath(
        metric.extractPath(0.0, progressLength),
        Offset.zero,
      );
    });

    canvas.drawPath(progressPath, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
