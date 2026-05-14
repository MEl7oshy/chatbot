import 'dart:math' as math;

import 'package:flutter/material.dart';

class SplashWaveOverlayPainter extends CustomPainter {
  const SplashWaveOverlayPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    void band(double baseY, double amplitude, Color color) {
      final path = Path()..moveTo(0, h);
      path.lineTo(0, baseY);
      for (double x = 0; x <= w; x += 6) {
        final t = (x / w) * 2 * math.pi;
        path.lineTo(x, baseY + amplitude * math.sin(t * 1.5));
      }
      path.lineTo(w, h);
      path.close();
      canvas.drawPath(path, Paint()..color = color);
    }

    band(h * 0.52, 22, const Color.fromARGB(231, 3, 38, 237));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
