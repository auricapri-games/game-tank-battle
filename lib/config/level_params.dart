import 'package:auricapri_engine/auricapri_engine.dart';

class TankBattleParams extends LevelParams {
  const TankBattleParams({
    required super.phase,
    required super.seed,
    required this.targetScore,
    required this.enemySpeed,
    required this.enemyShootCooldown,
    required this.solidWalls,
    required this.destructibleWalls,
  });

  factory TankBattleParams.fromPhase(int phase) {
    final p = phase < 1 ? 1 : phase;
    return TankBattleParams(
      phase: p,
      seed: p,
      targetScore: 5,
      enemySpeed: 50.0 + (p - 1) * 8,
      enemyShootCooldown: (1.6 - (p - 1) * 0.1).clamp(0.7, 1.6),
      solidWalls: p >= 4 ? 1 : 0,
      destructibleWalls: p < 3 ? 3 : 5,
    );
  }

  final int targetScore;
  final double enemySpeed;
  final double enemyShootCooldown;
  final int solidWalls;
  final int destructibleWalls;

  @override
  bool operator ==(Object other) =>
      other is TankBattleParams &&
      other.phase == phase &&
      other.seed == seed &&
      other.targetScore == targetScore &&
      other.enemySpeed == enemySpeed &&
      other.enemyShootCooldown == enemyShootCooldown &&
      other.solidWalls == solidWalls &&
      other.destructibleWalls == destructibleWalls;

  @override
  int get hashCode => Object.hash(
        phase,
        seed,
        targetScore,
        enemySpeed,
        enemyShootCooldown,
        solidWalls,
        destructibleWalls,
      );
}
