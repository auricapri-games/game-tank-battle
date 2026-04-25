import 'package:auricapri_engine/auricapri_engine.dart';
import 'package:flutter/foundation.dart';

import 'projectile.dart';
import 'tank.dart';
import 'wall.dart';

/// Logical arena dimensions. Renderer scales to fit the available widget.
const double kArenaWidth = 360;
const double kArenaHeight = 600;

/// Tank battle game state — immutable snapshot.
@immutable
class TankBattleState extends GameState {
  const TankBattleState({
    required super.phase,
    required super.score,
    required super.movesUsed,
    required super.isOver,
    required super.isWon,
    required this.player,
    required this.enemy,
    required this.projectiles,
    required this.walls,
    required this.playerCooldown,
    required this.enemyCooldown,
    required this.elapsed,
    required this.targetScore,
    required this.enemyMoveAngle,
    required this.enemyMoveTimer,
    this.lastImpactX,
    this.lastImpactY,
    this.lastImpactAt,
  });

  final Tank player;
  final Tank enemy;
  final List<Projectile> projectiles;
  final List<Wall> walls;
  final double playerCooldown;
  final double enemyCooldown;
  final double elapsed;
  final int targetScore;
  final double enemyMoveAngle;
  final double enemyMoveTimer;
  final double? lastImpactX;
  final double? lastImpactY;
  final double? lastImpactAt;

  TankBattleState copyWith({
    int? phase,
    int? score,
    int? movesUsed,
    bool? isOver,
    bool? isWon,
    Tank? player,
    Tank? enemy,
    List<Projectile>? projectiles,
    List<Wall>? walls,
    double? playerCooldown,
    double? enemyCooldown,
    double? elapsed,
    int? targetScore,
    double? enemyMoveAngle,
    double? enemyMoveTimer,
    double? lastImpactX,
    double? lastImpactY,
    double? lastImpactAt,
    bool clearImpact = false,
  }) =>
      TankBattleState(
        phase: phase ?? this.phase,
        score: score ?? this.score,
        movesUsed: movesUsed ?? this.movesUsed,
        isOver: isOver ?? this.isOver,
        isWon: isWon ?? this.isWon,
        player: player ?? this.player,
        enemy: enemy ?? this.enemy,
        projectiles: projectiles ?? this.projectiles,
        walls: walls ?? this.walls,
        playerCooldown: playerCooldown ?? this.playerCooldown,
        enemyCooldown: enemyCooldown ?? this.enemyCooldown,
        elapsed: elapsed ?? this.elapsed,
        targetScore: targetScore ?? this.targetScore,
        enemyMoveAngle: enemyMoveAngle ?? this.enemyMoveAngle,
        enemyMoveTimer: enemyMoveTimer ?? this.enemyMoveTimer,
        lastImpactX: clearImpact ? null : (lastImpactX ?? this.lastImpactX),
        lastImpactY: clearImpact ? null : (lastImpactY ?? this.lastImpactY),
        lastImpactAt: clearImpact ? null : (lastImpactAt ?? this.lastImpactAt),
      );
}
