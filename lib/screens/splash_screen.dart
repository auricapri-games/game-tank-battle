import 'dart:async';

import 'package:flutter/material.dart';

import '../ds/app_colors.dart';
import '../l10n/app_localizations.dart';
import '../widgets/gradient_background.dart';
import 'home_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  Timer? _navTimer;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..forward();
    _navTimer = Timer(const Duration(milliseconds: 1700), _go);
  }

  void _go() {
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(builder: (_) => const HomeScreen()),
    );
  }

  @override
  void dispose() {
    _navTimer?.cancel();
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      body: GradientBackground(
        child: Center(
          child: AnimatedBuilder(
            animation: _ctrl,
            builder: (context, _) => _content(l10n.appTitle, l10n.tagline),
          ),
        ),
      ),
    );
  }

  Widget _content(String title, String tagline) {
    final t = _ctrl.value;
    final scale = Curves.easeOutBack.transform(t.clamp(0.0, 1.0));
    final mascotScale = 0.4 + scale * 0.7;
    final fade = (t * 1.4).clamp(0.0, 1.0);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Transform.scale(
          scale: mascotScale,
          child: Image.asset(
            'assets/sprites/mascot.png',
            width: 180,
            height: 180,
          ),
        ),
        const SizedBox(height: 24),
        Opacity(
          opacity: fade,
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w800,
              color: AppColors.text,
              letterSpacing: 4,
              shadows: [Shadow(color: AppColors.primary, blurRadius: 16)],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Opacity(
          opacity: fade * 0.8,
          child: Text(
            tagline,
            style: const TextStyle(
              color: AppColors.text,
              fontSize: 11,
              letterSpacing: 1.2,
            ),
          ),
        ),
      ],
    );
  }
}
