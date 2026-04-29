import 'package:flutter/material.dart';

class BlueArrowPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // Draw arrow centered in the size box
    // Since we are replacing an Icon of size 80.h, let's draw relative to center
    final center = Offset(size.width / 2, size.height / 2);

    // We want the arrow to point UP (relative to its own coordinate space)
    // The rotation transform handles the direction.

    final path = Path();
    // Tip at top
    path.moveTo(center.dx, center.dy - 60);
    // Right Wing
    path.lineTo(center.dx + 20, center.dy + 20);
    // Indent at bottom center
    path.lineTo(center.dx, center.dy);
    // Left Wing
    path.lineTo(center.dx - 20, center.dy + 20);
    path.close();

    final paint = Paint()
      ..shader = const LinearGradient(
        colors: [Color(0xFF2196F3), Color(0xFF1976D2)],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ).createShader(path.getBounds())
      ..style = PaintingStyle.fill;

    // Glow/Shadow
    canvas.drawShadow(path, Colors.blue.withOpacity(0.5), 10, true);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
