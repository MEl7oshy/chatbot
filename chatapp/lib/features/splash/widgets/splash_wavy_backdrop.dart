import 'package:flutter/material.dart';

import 'splash_wave_overlay_painter.dart';

class SplashWavyBackdrop extends StatelessWidget {
  const SplashWavyBackdrop({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color.fromARGB(231, 3, 38, 237)],
              stops: [0.0, 0.22, 0.45, 0.72, 1.0],
            ),
          ),
        ),
        const Positioned.fill(
          child: CustomPaint(painter: SplashWaveOverlayPainter()),
        ),
      ],
    );
  }
}
