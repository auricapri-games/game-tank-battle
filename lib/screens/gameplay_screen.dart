import 'package:auricapri_games_common/auricapri_games_common.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import '../l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../config/level_params.dart';
import '../core/game_rules.dart';
import '../core/game_state.dart';
import '../core/level_generator.dart';
import '../core/moves.dart';
import '../ds/app_colors.dart';
import '../widgets/game_view.dart';
import '../widgets/gradient_background.dart';
import '../widgets/score_card.dart';
import '../widgets/sprite_loader.dart';
import '../widgets/tutorial_overlay.dart';
import 'game_over_screen.dart';
import 'level_complete_screen.dart';

class GameplayScreen extends StatefulWidget {
  const GameplayScreen({required this.phase, super.key});

  final int phase;

  @override
  State<GameplayScreen> createState() => _GameplayScreenState();
}

class _GameplayScreenState extends State<GameplayScreen>
    with SingleTickerProviderStateMixin {
  static const TankBattleRules _rules = TankBattleRules();
  static const TankBattleLevelGenerator _gen = TankBattleLevelGenerator();

  late final ValueNotifier<TankBattleState> _state;
  final ValueNotifier<bool> _showTutorial = ValueNotifier<bool>(true);
  final ValueNotifier<GameSprites?> _sprites =
      ValueNotifier<GameSprites?>(null);

  late final Ticker _ticker;
  Duration _last = Duration.zero;
  bool _navigated = false;

  @override
  void initState() {
    super.initState();
    final params = TankBattleParams.fromPhase(widget.phase);
    _state = ValueNotifier<TankBattleState>(_gen.generate(params));
    _ticker = createTicker(_onTick);
    WidgetsBinding.instance.addPostFrameCallback(_bootstrap);
  }

  Future<void> _bootstrap(Duration _) async {
    _sprites.value = await GameSprites.load();
    if (!mounted) return;
    _ticker.start();
  }

  @override
  void dispose() {
    _ticker
      ..stop()
      ..dispose();
    _state.dispose();
    _showTutorial.dispose();
    _sprites.dispose();
    super.dispose();
  }

  void _onTick(Duration elapsed) {
    final dt = _last == Duration.zero
        ? 0.016
        : (elapsed - _last).inMicroseconds / 1e6;
    _last = elapsed;
    final clamped = dt.clamp(0.0, 0.05);
    final next = _rules.applyMove(_state.value, TickMove(clamped));
    _state.value = next;
    if (next.isOver && !_navigated) {
      _navigated = true;
      _ticker.stop();
      WidgetsBinding.instance.addPostFrameCallback((_) => _onGameEnd(next));
    }
  }

  Future<void> _onGameEnd(TankBattleState s) async {
    final p = await SharedPreferences.getInstance();
    final wins = p.getInt('totalWins') ?? 0;
    final best = p.getInt('bestPhase') ?? 1;
    if (s.isWon) {
      await p.setInt('totalWins', wins + 1);
      final next = widget.phase + 1;
      if (next > best) {
        await p.setInt('bestPhase', next);
      }
    }
    if (!mounted) return;
    final route = s.isWon
        ? MaterialPageRoute<void>(
            builder: (_) => LevelCompleteScreen(phase: widget.phase),
          )
        : MaterialPageRoute<void>(
            builder: (_) => GameOverScreen(phase: widget.phase),
          );
    await Navigator.of(context).pushReplacement(route);
  }

  void _onMove(TankMove move) {
    if (move is! TickMove && _showTutorial.value) {
      _showTutorial.value = false;
    }
    _state.value = _rules.applyMove(_state.value, move);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      body: GradientBackground(
        child: SafeArea(
          child: Column(
            children: [
              _topBar(l10n),
              Expanded(child: _arena(l10n)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _arena(AppLocalizations l10n) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Stack(
        children: [
          Positioned.fill(child: _surface()),
          Positioned(
            left: 0,
            right: 0,
            bottom: 24,
            child: ValueListenableBuilder<bool>(
              valueListenable: _showTutorial,
              builder: (_, v, __) =>
                  TutorialOverlay(text: l10n.tutorial, visible: v),
            ),
          ),
        ],
      ),
    );
  }

  Widget _surface() {
    return ValueListenableBuilder<GameSprites?>(
      valueListenable: _sprites,
      builder: _surfaceWithSprites,
    );
  }

  Widget _surfaceWithSprites(
      BuildContext _, GameSprites? sprites, Widget? __,) {
    if (sprites == null) {
      return const _Loader();
    }
    return ValueListenableBuilder<TankBattleState>(
      valueListenable: _state,
      builder: (_, s, __) =>
          GameView(state: s, sprites: sprites, onMove: _onMove),
    );
  }

  Widget _topBar(AppLocalizations l10n) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 4, 16, 4),
      child: Row(
        children: [
          const AdaptiveBackButton(),
          const SizedBox(width: 8),
          Expanded(
            child: ValueListenableBuilder<TankBattleState>(
              valueListenable: _state,
              builder: (_, s, __) => _topBarContents(l10n, s),
            ),
          ),
        ],
      ),
    );
  }

  Widget _topBarContents(AppLocalizations l10n, TankBattleState s) {
    final ready = s.playerCooldown <= 0;
    final ammoLabel = ready ? l10n.ammoReady : l10n.reloading;
    final ammoValue = ready ? '✓' : '…';
    final ammoColor = ready ? AppColors.accent : AppColors.enemy;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        ScoreCard(
          label: l10n.phaseLabel,
          value: '${s.phase}',
          color: AppColors.primary,
        ),
        ScoreCard(
          label: l10n.currentScore,
          value: l10n.scoreOf(s.score, s.targetScore),
        ),
        ScoreCard(label: ammoLabel, value: ammoValue, color: ammoColor),
      ],
    );
  }
}

class _Loader extends StatelessWidget {
  const _Loader();
  @override
  Widget build(BuildContext context) =>
      const Center(child: CircularProgressIndicator(color: AppColors.accent));
}
