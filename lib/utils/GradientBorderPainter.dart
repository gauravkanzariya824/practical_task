import 'package:flutter/material.dart';

class GradientBorderPainter extends CustomPainter {
  final LinearGradient gradient;
  final double borderWidth;
  final BorderRadius borderRadius;

  GradientBorderPainter({
    required this.gradient,
    required this.borderWidth,
    required this.borderRadius,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final RRect outerRRect = borderRadius.toRRect(Offset.zero & size);
    final RRect innerRRect = borderRadius.toRRect(
      Rect.fromLTWH(
        borderWidth,
        borderWidth,
        size.width - 2 * borderWidth,
        size.height - 2 * borderWidth,
      ),
    );

    final Paint paint = Paint()
      ..shader = gradient.createShader(outerRRect.outerRect)
      ..style = PaintingStyle.stroke
      ..strokeWidth = borderWidth;

    canvas.drawDRRect(outerRRect, innerRRect, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true; // Or implement more specific logic for performance
  }
}
