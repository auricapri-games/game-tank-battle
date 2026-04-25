import 'package:auricapri_games_common/auricapri_games_common.dart';
import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';

import '../ds/app_colors.dart';
import '../widgets/gradient_background.dart';
import 'gameplay_screen.dart';
import 'home_screen.dart';

class LevelCompleteScreen extends StatelessWidget {
  const LevelCompleteScreen({required this.phase, super.key});

  final int phase;

  void _next(BuildContext context) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (_) => GameplayScreen(phase: _nextPhase()),
      ),
    );
  }

  int _nextPhase() => phase + 1;

  void _home(BuildContext context) {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute<void>(builder: (_) => const HomeScreen()),
      (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      body: GradientBackground(
        child: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(
                    'assets/sprites/explosion.png',
                    width: 120,
                    height: 120,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    l10n.victory,
                    style: const TextStyle(
                      color: AppColors.text,
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 3,
                      shadows: [
                        Shadow(color: AppColors.accent, blurRadius: 16),
                      ],
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '${l10n.phaseLabel} $phase',
                    style: const TextStyle(
                      color: AppColors.text,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: 32),
                  PrimaryButton(
                    label: l10n.nextPhase,
                    icon: Icons.fast_forward_rounded,
                    onPressed: () => _next(context),
                  ),
                  const SizedBox(height: 12),
                  TextButton(
                    onPressed: () => _home(context),
                    child: Text(
                      l10n.backHome,
                      style: const TextStyle(color: AppColors.text),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
