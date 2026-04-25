import 'package:flutter_test/flutter_test.dart';
import 'package:game_tank_battle/config/level_params.dart';
import 'package:game_tank_battle/core/game_state.dart';
import 'package:game_tank_battle/core/level_generator.dart';

void main() {
  const gen = TankBattleLevelGenerator();

  group('TankBattleLevelGenerator', () {
    test('generates initial state with player + enemy alive', () {
      final s = gen.generate(TankBattleParams.fromPhase(1));
      expect(s.player.alive, isTrue);
      expect(s.enemy.alive, isTrue);
      expect(s.score, 0);
      expect(s.isOver, isFalse);
    });

    test('walls span all three lanes', () {
      final s = gen.generate(TankBattleParams.fromPhase(1));
      expect(s.walls.length, greaterThanOrEqualTo(3));
    });

    test('player starts at bottom of arena', () {
      final s = gen.generate(TankBattleParams.fromPhase(1));
      expect(s.player.y, greaterThan(kArenaHeight / 2));
      expect(s.enemy.y, lessThan(kArenaHeight / 2));
    });

    test('seed determinism — same phase gives same wall layout', () {
      final a = gen.generate(TankBattleParams.fromPhase(2));
      final b = gen.generate(TankBattleParams.fromPhase(2));
      expect(a.walls.length, b.walls.length);
      for (var i = 0; i < a.walls.length; i++) {
        expect(a.walls[i].x, b.walls[i].x);
      }
    });

    test('1000 random seeds all validate solvable', () {
      for (var phase = 1; phase <= 1000; phase++) {
        final s = gen.generate(TankBattleParams.fromPhase(phase));
        expect(gen.validateSolvable(s), isTrue, reason: 'phase=$phase');
      }
    });
  });
}
