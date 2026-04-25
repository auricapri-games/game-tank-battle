import 'package:flutter_test/flutter_test.dart';
import 'package:game_tank_battle/config/level_params.dart';

void main() {
  group('TankBattleParams.fromPhase', () {
    test('phase 1 has gentle defaults', () {
      final p = TankBattleParams.fromPhase(1);
      expect(p.phase, 1);
      expect(p.targetScore, 5);
      expect(p.solidWalls, 0);
      expect(p.destructibleWalls, 3);
      expect(p.enemyShootCooldown, closeTo(1.6, 0.001));
    });

    test('phase 5 ramps difficulty', () {
      final p = TankBattleParams.fromPhase(5);
      expect(p.solidWalls, 1);
      expect(p.destructibleWalls, 5);
      expect(p.enemySpeed, greaterThan(50));
      expect(p.enemyShootCooldown, lessThan(1.6));
    });

    test('phase clamps to a sane minimum cooldown', () {
      final p = TankBattleParams.fromPhase(50);
      expect(p.enemyShootCooldown, greaterThanOrEqualTo(0.7));
    });

    test('phase < 1 is normalized to 1', () {
      final p = TankBattleParams.fromPhase(0);
      expect(p.phase, 1);
    });

    test('equality is structural', () {
      expect(
        TankBattleParams.fromPhase(3) == TankBattleParams.fromPhase(3),
        isTrue,
      );
      expect(
        TankBattleParams.fromPhase(3) == TankBattleParams.fromPhase(4),
        isFalse,
      );
    });
  });
}
