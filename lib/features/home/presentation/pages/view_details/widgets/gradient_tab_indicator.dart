import 'package:flutter/material.dart';

/// Custom Gradient Tab Underline Indicator.
class GradientTabIndicator extends Decoration {
  final double indicatorHeight;
  final Gradient gradient;

  const GradientTabIndicator({
    this.indicatorHeight = 3.0,
    required this.gradient,
  });

  @override
  BoxPainter createBoxPainter([VoidCallback? onChanged]) {
    return _GradientPainter(indicatorHeight, gradient);
  }
}

class _GradientPainter extends BoxPainter {
  final double indicatorHeight;
  final Gradient gradient;

  _GradientPainter(this.indicatorHeight, this.gradient);

  @override
  void paint(Canvas canvas, Offset offset, ImageConfiguration cfg) {
    final double width = cfg.size!.width;
    final double height = cfg.size!.height;

    final Rect rect = Rect.fromLTWH(
      offset.dx,
      offset.dy + height - indicatorHeight,
      width,
      indicatorHeight,
    );

    final Paint paint = Paint()
      ..shader = gradient.createShader(rect)
      ..style = PaintingStyle.fill;

    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, Radius.circular(indicatorHeight / 2)),
      paint,
    );
  }
}
