import 'package:flutter/material.dart';

class CustomSplashAnimation extends CustomPainter {
  final BuildContext context;
  double position, opacity;
  double width = 0.2;
  final Color color;
  final Alignment begin, end;
  final BorderRadius? borderRadius;

  CustomSplashAnimation(
      {required this.context,
      required this.position,
      required this.color,
      required this.opacity,
      required this.begin,
      required this.end,
      this.borderRadius});

  //Custom Painter to paint one frame of the animation. This is called in a loop to animate
  @override
  void paint(Canvas canvas, Size size) {
    var paint = Paint();
    var stops = [
      0.0,
      position,
      (position + width) > 1 ? 1.0 : position + width,
      (position + (width * 2)) > 1 ? 1.0 : position + (width * 2),
      1.0
    ];
    paint.style = PaintingStyle.fill;

    /// +0.6 因为动效是斜向，圆角太小bottom right 会有一点覆盖不全,增加一点宽度
    var rect = Rect.fromLTRB(0, 0, size.width + 0.6, size.height);
    paint.shader = LinearGradient(
      tileMode: TileMode.clamp, // 从 decal 改为 clamp
      begin: begin,
      end: end,
      stops: stops,
      colors: [
        Colors.transparent,
        (color).withOpacity(0.05),
        (color).withOpacity(opacity),
        (color).withOpacity(0.05),
        Colors.transparent
      ],
    ).createShader(rect);

    if (borderRadius != null) {
      RRect borderRadiusRect = RRect.fromLTRBAndCorners(
          rect.left, rect.top, rect.right, rect.bottom,
          topLeft: borderRadius!.topLeft,
          topRight: borderRadius!.topRight,
          bottomLeft: borderRadius!.bottomLeft,
          bottomRight: borderRadius!.bottomRight);
      canvas.drawRRect(borderRadiusRect, paint);
    } else {
      canvas.drawRect(rect, paint);
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    if (oldDelegate is CustomSplashAnimation) {
      return position != oldDelegate.position;
    }
    return true;
  }
}
