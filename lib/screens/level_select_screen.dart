import 'package:auricapri_games_common/auricapri_games_common.dart';
import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../ds/app_colors.dart';
import '../widgets/gradient_background.dart';
import 'gameplay_screen.dart';

class LevelSelectScreen extends StatefulWidget {
  const LevelSelectScreen({super.key});

  @override
  State<LevelSelectScreen> createState() => _LevelSelectScreenState();
}

class _LevelSelectScreenState extends State<LevelSelectScreen> {
  final ValueNotifier<int> _bestPhase = ValueNotifier<int>(1);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(_loadBest);
  }

  Future<void> _loadBest(Duration _) async {
    final p = await SharedPreferences.getInstance();
    if (!mounted) return;
    _bestPhase.value = p.getInt('bestPhase') ?? 1;
  }

  @override
  void dispose() {
    _bestPhase.dispose();
    super.dispose();
  }

  void _start(int phase) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (_) => GameplayScreen(phase: phase),
      ),
    );
  }

  Widget _buildTile(int idx, int best) {
    final phase = idx + 1;
    final unlocked = phase <= best;
    return _LevelTile(
      phase: phase,
      unlocked: unlocked,
      onTap: unlocked ? () => _start(phase) : null,
    );
  }

  Widget _grid(int best) {
    return GridView.builder(
      padding: const EdgeInsets.all(20),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 1,
      ),
      itemCount: 16,
      itemBuilder: (_, idx) => _buildTile(idx, best),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      body: GradientBackground(
        child: SafeArea(
          child: Column(
            children: [
              _appBar(l10n.levelSelect),
              Expanded(
                child: ValueListenableBuilder<int>(
                  valueListenable: _bestPhase,
                  builder: (_, best, __) => _grid(best),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _appBar(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 4, 16, 8),
      child: Row(
        children: [
          const AdaptiveBackButton(),
          const SizedBox(width: 8),
          Text(
            title,
            style: const TextStyle(
              color: AppColors.text,
              fontSize: 18,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.2,
            ),
          ),
        ],
      ),
    );
  }
}

class _LevelTile extends StatelessWidget {
  const _LevelTile({
    required this.phase,
    required this.unlocked,
    required this.onTap,
  });

  final int phase;
  final bool unlocked;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final color = unlocked ? AppColors.primary : AppColors.secondary;
    return Material(
      color: AppColors.background.withOpacity(0.55),
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: _tileBody(color),
      ),
    );
  }

  Widget _tileBody(Color color) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color, width: 1.4),
        boxShadow: unlocked ? _glow(color) : null,
      ),
      alignment: Alignment.center,
      child: unlocked ? _phaseLabel(color) : _lockIcon(),
    );
  }

  List<BoxShadow> _glow(Color color) => [
        BoxShadow(
          color: color.withOpacity(0.3),
          blurRadius: 10,
          offset: const Offset(0, 4),
        ),
      ];

  Widget _phaseLabel(Color color) {
    return Text(
      '$phase',
      style: TextStyle(
        color: AppColors.text,
        fontSize: 16,
        fontWeight: FontWeight.w800,
        shadows: [Shadow(color: color.withOpacity(0.7), blurRadius: 8)],
      ),
    );
  }

  Widget _lockIcon() => const Icon(
        Icons.lock_outline_rounded,
        color: AppColors.secondary,
        size: 22,
      );
}
