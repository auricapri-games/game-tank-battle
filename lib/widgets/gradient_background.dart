import 'package:flutter/material.dart';

import '../ds/app_colors.dart';

class GradientBackground extends StatelessWidget {
  const GradientBackground({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppColors.background,
            AppColors.backgroundAlt,
            AppColors.background,
          ],
          stops: [0, 0.55, 1],
        ),
      ),
      child: Stack(
        children: [
          Positioned.fill(child: _StarField()),
          child,
        ],
      ),
    );
  }
}

class _StarField extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return CustomPaint(painter: _StarPainter());
  }
}

class _StarPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = AppColors.text.withOpacity(0.15);
    const seeds = <(double, double, double)>[
      (0.10, 0.12, 1.6),
      (0.20, 0.45, 1.0),
      (0.34, 0.18, 1.4),
      (0.44, 0.64, 1.2),
      (0.55, 0.22, 1.6),
      (0.62, 0.38, 1.0),
      (0.72, 0.81, 1.4),
      (0.81, 0.16, 1.2),
      (0.90, 0.60, 1.4),
      (0.16, 0.85, 1.0),
      (0.50, 0.92, 1.2),
      (0.86, 0.92, 1.6),
    ];
    for (final s in seeds) {
      canvas.drawCircle(
        Offset(s.$1 * size.width, s.$2 * size.height),
        s.$3,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
