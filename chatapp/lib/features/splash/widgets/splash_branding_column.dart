import 'package:flutter/material.dart';

class SplashBrandingColumn extends StatelessWidget {
  const SplashBrandingColumn({super.key});

  static const _logoAsset = 'assets/images/splash_logo.png';

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              _logoAsset,
              width: 220,
              height: 220,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) => const Icon(
                Icons.school_rounded,
                size: 120,
                color: Colors.white70,
              ),
            ),
            const SizedBox(height: 28),
            Text(
              'Faculty of Computers and Information',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.95),
                fontSize: 18,
                fontWeight: FontWeight.w600,
                height: 1.4,
                shadows: const [
                  Shadow(
                    color: Color(0x66000000),
                    blurRadius: 12,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
