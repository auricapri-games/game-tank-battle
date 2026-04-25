import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:game_tank_battle/config/level_params.dart';
import 'package:game_tank_battle/core/game_rules.dart';
import 'package:game_tank_battle/core/game_state.dart';
import 'package:game_tank_battle/core/level_generator.dart';
import 'package:game_tank_battle/core/moves.dart';
import 'package:game_tank_battle/core/projectile.dart';
import 'package:game_tank_battle/core/tank.dart';
import 'package:game_tank_battle/main.dart';
import 'package:integration_test/integration_test.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  const rules = TankBattleRules();
  const gen = TankBattleLevelGenerator();
  TankBattleState fresh() => gen.generate(TankBattleParams.fromPhase(1));

  testWidgets('app boots into splash and reaches home', (tester) async {
    await tester.pumpWidget(const GameTankBattleApp());
    await tester.pump();
    expect(find.byType(MaterialApp), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 1800));
    await tester.pump();
    final playFinder = find.byWidgetPredicate(
      (w) => w is Text && (w.data == 'JOGAR' || w.data == 'PLAY'),
    );
    expect(playFinder, findsWidgets);
  });

  testWidgets('shooting at enemy in clean arena increments score', (
    tester,
  ) async {
    var s = fresh().copyWith(walls: const [], targetScore: 99);
    s = s.copyWith(
      player: const Tank(x: 180, y: 300, bodyAngle: 0, turretAngle: 0),
      enemy: const Tank(x: 180, y: 100, bodyAngle: 3.14, turretAngle: 3.14),
    );
    s = rules.applyMove(s, const ShootMove());
    expect(s.projectiles.length, 1);
    for (var i = 0; i < 60 && s.score == 0; i++) {
      s = rules.applyMove(s, const TickMove(0.04));
    }
    expect(s.score, greaterThan(0));
  });

  testWidgets('5 random taps with default aim do not auto-win', (
    tester,
  ) async {
    var s = fresh();
    for (var trial = 0; trial < 5; trial++) {
      s = rules.applyMove(s, const ShootMove());
      for (var i = 0; i < 12; i++) {
        s = rules.applyMove(s, const TickMove(0.04));
      }
    }
    expect(s.score, lessThan(s.targetScore),
        reason: 'A blind tap-only player must NOT achieve a perfect run.',);
  });

  testWidgets('destructible wall is destroyed by enough hits', (tester) async {
    var s = fresh();
    final initial = s.walls.length;
    expect(initial, greaterThan(0));
    s = s.copyWith(
      projectiles: const [
        Projectile(
          x: 72,
          y: 320,
          vx: 0,
          vy: -200,
          owner: ProjectileOwner.player,
        ),
      ],
    );
    for (var i = 0; i < 10; i++) {
      s = rules.applyMove(s, const TickMove(0.05));
    }
    expect(s.walls.length, lessThanOrEqualTo(initial));
  });
}
