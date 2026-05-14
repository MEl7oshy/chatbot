import 'package:flutter/material.dart';

import 'widgets/splash_branding_column.dart';
import 'widgets/splash_wavy_backdrop.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          const SplashWavyBackdrop(),
          SafeArea(child: const Center(child: SplashBrandingColumn())),
        ],
      ),
    );
  }
}
