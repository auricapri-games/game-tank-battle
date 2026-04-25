import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:game_tank_battle/config/level_params.dart';
import 'package:game_tank_battle/core/game_rules.dart';
import 'package:game_tank_battle/core/game_state.dart';
import 'package:game_tank_battle/core/level_generator.dart';
import 'package:game_tank_battle/core/moves.dart';
import 'package:game_tank_battle/core/projectile.dart';
import 'package:game_tank_battle/core/tank.dart';
import 'package:game_tank_battle/core/wall.dart';

void main() {
  const rules = TankBattleRules();
  const gen = TankBattleLevelGenerator();

  TankBattleState fresh([int phase = 1]) =>
      gen.generate(TankBattleParams.fromPhase(phase));

  group('drag', () {
    test('drag rotates body and moves toward direction', () {
      final s = fresh();
      final next = rules.applyMove(s, const DragMove(0, -10));
      expect(next.player.y, lessThan(s.player.y));
      expect(next.player.bodyAngle, closeTo(0, 0.001));
    });

    test('drag does not push tank into a wall', () {
      var s = fresh().copyWith(
        player: const Tank(
          x: 60,
          y: 300,
          bodyAngle: 0,
          turretAngle: 0,
        ),
        walls: const [
          Wall(x: 90, y: 300, size: 50, kind: WallKind.solid, hp: 999),
        ],
      );
      for (var i = 0; i < 30; i++) {
        s = rules.applyMove(s, const DragMove(10, 0));
      }
      expect(s.player.x, lessThan(85));
    });
  });

  group('shoot', () {
    test('shoot spawns a projectile and starts cooldown', () {
      final s = fresh();
      final next = rules.applyMove(s, const ShootMove());
      expect(next.projectiles.length, 1);
      expect(next.projectiles.first.owner, ProjectileOwner.player);
      expect(next.playerCooldown, greaterThan(0));
    });

    test('shoot during cooldown is rejected', () {
      var s = fresh();
      s = rules.applyMove(s, const ShootMove());
      final shotsAfter = s.projectiles.length;
      s = rules.applyMove(s, const ShootMove());
      expect(s.projectiles.length, shotsAfter);
    });

    test('isLegal blocks shoot while reloading', () {
      final s = fresh();
      final next = rules.applyMove(s, const ShootMove());
      expect(rules.isLegal(next, const ShootMove()), isFalse);
    });
  });

  group('tick', () {
    test('tick moves projectile through space', () {
      var s = fresh();
      s = rules.applyMove(s, const ShootMove());
      final p0 = s.projectiles.first;
      s = rules.applyMove(s, const TickMove(0.05));
      expect(s.projectiles.first.y, lessThan(p0.y));
    });

    test('player projectile hitting enemy increments score', () {
      var s = fresh().copyWith(
        player: const Tank(x: 180, y: 300, bodyAngle: 0, turretAngle: 0),
        enemy: const Tank(x: 180, y: 100, bodyAngle: math.pi, turretAngle: math.pi),
        walls: const [],
      );
      s = rules.applyMove(s, const ShootMove());
      for (var i = 0; i < 60 && s.score == 0; i++) {
        s = rules.applyMove(s, const TickMove(0.04));
      }
      expect(s.score, greaterThanOrEqualTo(1));
    });

    test('hitting target score wins the game', () {
      var s = fresh().copyWith(targetScore: 1, walls: const []);
      s = s.copyWith(
        player: const Tank(x: 180, y: 300, bodyAngle: 0, turretAngle: 0),
        enemy: const Tank(x: 180, y: 100, bodyAngle: math.pi, turretAngle: math.pi),
      );
      s = rules.applyMove(s, const ShootMove());
      for (var i = 0; i < 60 && !s.isOver; i++) {
        s = rules.applyMove(s, const TickMove(0.04));
      }
      expect(s.isOver, isTrue);
      expect(s.isWon, isTrue);
    });

    test('enemy projectile hitting player ends game in loss', () {
      var s = fresh().copyWith(walls: const []);
      s = s.copyWith(
        projectiles: const [
          Projectile(
            x: 180,
            y: 540 - 40,
            vx: 0,
            vy: 200,
            owner: ProjectileOwner.enemy,
          ),
        ],
      );
      for (var i = 0; i < 30 && !s.isOver; i++) {
        s = rules.applyMove(s, const TickMove(0.05));
      }
      expect(s.isOver, isTrue);
      expect(s.isWon, isFalse);
    });

    test('out of arena projectiles disappear', () {
      var s = fresh().copyWith(
        projectiles: const [
          Projectile(
            x: -10,
            y: 100,
            vx: -100,
            vy: 0,
            owner: ProjectileOwner.player,
          ),
        ],
        walls: const [],
      );
      s = rules.applyMove(s, const TickMove(0.05));
      expect(s.projectiles, isEmpty);
    });

    test('destructible wall absorbs hits and disappears', () {
      var s = fresh().copyWith(
        walls: const [
          Wall(x: 180, y: 300, size: 50, kind: WallKind.destructible, hp: 1),
        ],
        projectiles: const [
          Projectile(
            x: 180,
            y: 320,
            vx: 0,
            vy: -100,
            owner: ProjectileOwner.player,
          ),
        ],
      );
      s = rules.applyMove(s, const TickMove(0.05));
      expect(s.walls, isEmpty);
    });

    test('moves on a finished game are no-ops', () {
      final dead = fresh().copyWith(isOver: true);
      final next = rules.applyMove(dead, const ShootMove());
      expect(identical(next, dead), isTrue);
    });
  });

  group('anti-fake-mechanic', () {
    test('5 random taps from start do NOT auto-score', () {
      var s = fresh();
      for (var i = 0; i < 5; i++) {
        s = rules.applyMove(s, const ShootMove());
        for (var j = 0; j < 10; j++) {
          s = rules.applyMove(s, const TickMove(0.04));
        }
      }
      expect(s.score, lessThan(5));
    });
  });
}
