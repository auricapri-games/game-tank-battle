import 'dart:math' as math;

import 'package:auricapri_engine/auricapri_engine.dart';

import '../config/level_params.dart';
import 'game_state.dart';
import 'tank.dart';
import 'wall.dart';

const double _wallSize = 50;

class TankBattleLevelGenerator
    extends LevelGenerator<TankBattleParams, TankBattleState> {
  const TankBattleLevelGenerator();

  @override
  TankBattleState generate(TankBattleParams params) {
    final rng = math.Random(params.seed);
    final walls = <Wall>[];
    final solidCount = params.solidWalls;
    final destrCount = params.destructibleWalls;
    final centerY = kArenaHeight / 2;
    final lanes = <double>[
      kArenaWidth * 0.20,
      kArenaWidth * 0.50,
      kArenaWidth * 0.80,
    ];
    for (var i = 0; i < lanes.length; i++) {
      final lane = lanes[i];
      final isSolid = i.isOdd && solidCount > 0;
      walls.add(
        Wall(
          x: lane,
          y: centerY + (rng.nextDouble() * 30 - 15),
          size: _wallSize,
          kind: isSolid ? WallKind.solid : WallKind.destructible,
          hp: isSolid ? 999 : 2,
        ),
      );
    }
    if (params.phase >= 3 && destrCount > 3) {
      walls.add(
        Wall(
          x: kArenaWidth * 0.35,
          y: centerY - 80,
          size: _wallSize,
          kind: WallKind.destructible,
          hp: 2,
        ),
      );
      walls.add(
        Wall(
          x: kArenaWidth * 0.65,
          y: centerY + 80,
          size: _wallSize,
          kind: WallKind.destructible,
          hp: 2,
        ),
      );
    }

    return TankBattleState(
      phase: params.phase,
      score: 0,
      movesUsed: 0,
      isOver: false,
      isWon: false,
      player: const Tank(
        x: kArenaWidth / 2,
        y: kArenaHeight - 60,
        bodyAngle: 0,
        turretAngle: 0,
      ),
      enemy: const Tank(
        x: kArenaWidth / 2,
        y: 60,
        bodyAngle: 3.14159,
        turretAngle: 3.14159,
      ),
      projectiles: const [],
      walls: walls,
      playerCooldown: 0,
      enemyCooldown: params.enemyShootCooldown,
      elapsed: 0,
      targetScore: params.targetScore,
      enemyMoveAngle: 0,
      enemyMoveTimer: 0,
    );
  }

  @override
  bool validateSolvable(TankBattleState state) {
    if (state.player.x < 0 || state.player.x > kArenaWidth) return false;
    if (state.enemy.x < 0 || state.enemy.x > kArenaWidth) return false;
    if (state.targetScore <= 0) return false;
    return true;
  }
}
