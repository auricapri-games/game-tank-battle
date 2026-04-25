import 'dart:math' as math;
import 'package:flutter/material.dart';

import '../core/game_state.dart';
import '../core/moves.dart';
import 'arena_painter.dart';
import 'sprite_loader.dart';

typedef MoveSink = void Function(TankMove move);

class GameView extends StatelessWidget {
  const GameView({
    required this.state,
    required this.sprites,
    required this.onMove,
    super.key,
  });

  final TankBattleState state;
  final GameSprites sprites;
  final MoveSink onMove;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: _surface);
  }

  Widget _surface(BuildContext context, BoxConstraints c) {
    final scale = _scaleFor(c.maxWidth, c.maxHeight);
    return _GestureLayer(
      scale: scale,
      onMove: onMove,
      child: CustomPaint(
        painter: ArenaPainter(
          state: state,
          playerBody: sprites.playerBody,
          playerTurret: sprites.playerTurret,
          enemyBody: sprites.enemyBody,
          enemyTurret: sprites.enemyTurret,
          projectile: sprites.projectile,
          wallSolid: sprites.wallSolid,
          wallDestructible: sprites.wallDestructible,
          explosion: sprites.explosion,
        ),
        size: Size.infinite,
      ),
    );
  }

  static double _scaleFor(double w, double h) {
    final sx = w / kArenaWidth;
    final sy = h / kArenaHeight;
    return math.min(sx, sy);
  }
}

class _GestureLayer extends StatelessWidget {
  const _GestureLayer({
    required this.scale,
    required this.onMove,
    required this.child,
  });

  final double scale;
  final MoveSink onMove;
  final Widget child;

  void _handleTap(TapDownDetails _) {
    onMove(const ShootMove());
  }

  void _handleDrag(DragUpdateDetails details) {
    final s = scale;
    final dx = details.delta.dx / s;
    final dy = details.delta.dy / s;
    onMove(DragMove(dx, dy));
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: _handleTap,
      onPanUpdate: _handleDrag,
      child: child,
    );
  }
}
