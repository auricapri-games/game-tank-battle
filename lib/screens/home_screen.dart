import 'package:auricapri_games_common/auricapri_games_common.dart';
import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../ds/app_colors.dart';
import '../widgets/gradient_background.dart';
import '../widgets/score_card.dart';
import 'gameplay_screen.dart';
import 'level_select_screen.dart';
import 'remove_ads_screen.dart';
import 'settings_screen.dart';
import 'tank_legal_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ValueNotifier<int> _bestPhase = ValueNotifier<int>(1);
  final ValueNotifier<int> _wins = ValueNotifier<int>(0);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadBest();
      _maybeShowConsent();
    });
  }

  @override
  void dispose() {
    _bestPhase.dispose();
    _wins.dispose();
    super.dispose();
  }

  Future<void> _loadBest() async {
    final p = await SharedPreferences.getInstance();
    if (!mounted) return;
    _bestPhase.value = p.getInt('bestPhase') ?? 1;
    _wins.value = p.getInt('totalWins') ?? 0;
  }

  Future<void> _maybeShowConsent() async {
    await ConsentService.load();
    if (!mounted) return;
    await ConsentService.ensureConsent(context);
  }

  void _play() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => GameplayScreen(phase: _bestPhase.value),
      ),
    );
  }

  void _open(Widget screen) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => screen),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      body: GradientBackground(
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                child: ConstrainedBox(
                  constraints:
                      BoxConstraints(minHeight: constraints.maxHeight),
                  child: IntrinsicHeight(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 16,),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _hero(l10n),
                          _scoreRow(l10n),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 4),
                            child: PrimaryButton(
                              label: l10n.play,
                              icon: Icons.play_arrow_rounded,
                              onPressed: _play,
                            ),
                          ),
                          _secondaryButtons(l10n),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _hero(AppLocalizations l10n) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Hero(
          tag: 'mascot',
          child: Image.asset(
            'assets/sprites/mascot.png',
            width: 160,
            height: 160,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          l10n.appTitle,
          style: const TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.w800,
            color: AppColors.text,
            letterSpacing: 3,
            shadows: [Shadow(color: AppColors.primary, blurRadius: 18)],
          ),
        ),
        const SizedBox(height: 6),
        Text(
          l10n.tagline,
          style: const TextStyle(
            color: AppColors.text,
            fontSize: 10,
            letterSpacing: 1.2,
          ),
        ),
      ],
    );
  }

  Widget _scoreRow(AppLocalizations l10n) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ValueListenableBuilder<int>(
          valueListenable: _bestPhase,
          builder: (_, v, __) => ScoreCard(label: l10n.bestScore, value: '$v'),
        ),
        const SizedBox(width: 16),
        ValueListenableBuilder<int>(
          valueListenable: _wins,
          builder: (_, v, __) => ScoreCard(
            label: l10n.currentScore,
            value: '$v',
            color: AppColors.primary,
          ),
        ),
      ],
    );
  }

  Widget _secondaryButtons(AppLocalizations l10n) {
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 10,
      runSpacing: 8,
      children: [
        _MiniButton(
          icon: Icons.dashboard_customize_rounded,
          label: l10n.levelSelect,
          onTap: () => _open(const LevelSelectScreen()),
        ),
        _MiniButton(
          icon: Icons.settings_rounded,
          label: l10n.settings,
          onTap: () => _open(const SettingsScreen()),
        ),
        _MiniButton(
          icon: Icons.block_rounded,
          label: l10n.removeAds,
          onTap: () => _open(const RemoveAdsScreen()),
        ),
        _MiniButton(
          icon: Icons.gavel_outlined,
          label: l10n.legal,
          onTap: () => _open(const TankLegalScreen()),
        ),
      ],
    );
  }
}

class _MiniButton extends StatelessWidget {
  const _MiniButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.background.withOpacity(0.55),
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.secondary, width: 1),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: AppColors.accent, size: 18),
              const SizedBox(width: 8),
              Text(
                label,
                style: const TextStyle(
                  color: AppColors.text,
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.8,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
