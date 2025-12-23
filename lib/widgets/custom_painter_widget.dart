import 'package:flutter/material.dart';
import 'package:onboarding/onboarding.dart';

class CustomPainterWidget extends ShapePainter {
  CustomPainterWidget({
    required super.netDragPercent,
    required super.pagesLength,
    required super.currentPageIndex,
    required super.slideDirection,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final Paint activePaint = Paint()
      ..color = Color(0xFFE2BE7F)
      ..strokeCap = StrokeCap.round;

    final Paint inactivePaint = Paint()
      ..color = Colors.grey
      ..strokeCap = StrokeCap.round;

    const double width = 20;
    const double height = 6;
    const double spacing = 10;

    final double totalWidth = pagesLength * width + (pagesLength - 1) * spacing;
    final double startX = (size.width - totalWidth) / 2;
    final double dy = size.height / 2;

    for (int i = 0; i < pagesLength; i++) {
      double dx = startX + i * (width + spacing);
      final rect = Rect.fromCenter(
        center: Offset(dx, dy),
        width: width,
        height: height,
      );

      if (i == currentPageIndex) {
        canvas.drawRect(rect, activePaint);
      } else {
        canvas.drawCircle(Offset(dx, dy), 5, inactivePaint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainterWidget oldDelegate) {
    return oldDelegate.currentPageIndex != currentPageIndex;
  }

  @override
  paintActiveIndicators(Canvas canvas, Size size, Paint paint, Path path) {}

  @override
  paintInactiveIndicators(Canvas canvas, Size size, Paint paint, Path path) {}
}
