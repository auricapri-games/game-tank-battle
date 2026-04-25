import 'package:flutter/material.dart';

import '../ds/app_colors.dart';

class TutorialOverlay extends StatelessWidget {
  const TutorialOverlay({
    required this.text,
    required this.visible,
    super.key,
  });

  final String text;
  final bool visible;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: AnimatedOpacity(
        opacity: visible ? 1 : 0,
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeOutCubic,
        child: Center(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
            decoration: BoxDecoration(
              color: AppColors.background.withOpacity(0.78),
              borderRadius: BorderRadius.circular(40),
              border: Border.all(color: AppColors.accent, width: 1.4),
            ),
            child: Text(
              text,
              style: const TextStyle(
                color: AppColors.text,
                fontSize: 11,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.0,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
