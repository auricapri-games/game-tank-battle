import 'dart:math' as math;

import 'package:auricapri_engine/auricapri_engine.dart';

import '../config/level_params.dart';
import 'game_state.dart';
import 'moves.dart';
import 'projectile.dart';
import 'tank.dart';
import 'wall.dart';

const double _tankRadius = 24;
const double _projectileSpeed = 240;
const double _playerShootCooldown = 0.45;
const double _playerDragGain = 0.55;

class TankBattleRules
    extends GameRules<TankBattleParams, TankBattleState, TankMove> {
  const TankBattleRules();

  @override
  TankBattleState applyMove(TankBattleState state, TankMove move) {
    if (state.isOver) {
      return state;
    }
    if (move is TickMove) {
      return _tick(state, move.dt);
    }
    if (move is DragMove) {
      return _drag(state, move.dx, move.dy);
    }
    if (move is ShootMove) {
      return _shoot(state);
    }
    return state;
  }

  @override
  bool isLegal(TankBattleState state, TankMove move) {
    if (state.isOver) {
      return false;
    }
    if (move is ShootMove) {
      return state.playerCooldown <= 0;
    }
    return true;
  }

  TankBattleState _drag(TankBattleState s, double dx, double dy) {
    if (dx.abs() < 0.001 && dy.abs() < 0.001) {
      return s;
    }
    final newAngle = math.atan2(dx, -dy);
    final magnitude = math.sqrt(dx * dx + dy * dy);
    final clampedMag = math.min(magnitude, 12);
    final stepX = math.sin(newAngle) * clampedMag * _playerDragGain;
    final stepY = -math.cos(newAngle) * clampedMag * _playerDragGain;
    final candidateX = (s.player.x + stepX).clamp(_tankRadius,
        kArenaWidth - _tankRadius,);
    final candidateY = (s.player.y + stepY).clamp(_tankRadius,
        kArenaHeight - _tankRadius,);
    final blocked = _collidesWithWall(candidateX, candidateY, s.walls);
    return s.copyWith(
      player: s.player.copyWith(
        x: blocked ? s.player.x : candidateX,
        y: blocked ? s.player.y : candidateY,
        bodyAngle: newAngle,
        turretAngle: newAngle,
      ),
    );
  }

  TankBattleState _shoot(TankBattleState s) {
    if (s.playerCooldown > 0) {
      return s;
    }
    final m = s.player.muzzle();
    final ang = s.player.turretAngle;
    final p = Projectile(
      x: m.x,
      y: m.y,
      vx: math.sin(ang) * _projectileSpeed,
      vy: -math.cos(ang) * _projectileSpeed,
      owner: ProjectileOwner.player,
    );
    return s.copyWith(
      projectiles: [...s.projectiles, p],
      playerCooldown: _playerShootCooldown,
    );
  }

  TankBattleState _tick(TankBattleState s, double dt) {
    var next = s.copyWith(
      elapsed: s.elapsed + dt,
      playerCooldown: math.max(0, s.playerCooldown - dt),
      enemyCooldown: math.max(0, s.enemyCooldown - dt),
      enemyMoveTimer: math.max(0, s.enemyMoveTimer - dt),
    );
    next = _stepEnemy(next, dt);
    next = _stepProjectiles(next, dt);
    next = _expireImpact(next);
    return next;
  }

  TankBattleState _expireImpact(TankBattleState s) {
    if (s.lastImpactAt == null) {
      return s;
    }
    if (s.elapsed - s.lastImpactAt! > 0.4) {
      return s.copyWith(clearImpact: true);
    }
    return s;
  }

  TankBattleState _stepEnemy(TankBattleState s, double dt) {
    if (!s.enemy.alive) {
      return s;
    }
    final params = TankBattleParams.fromPhase(s.phase);
    var moveAngle = s.enemyMoveAngle;
    var moveTimer = s.enemyMoveTimer;
    if (moveTimer <= 0) {
      final rng = math.Random(((s.elapsed * 1000).floor() ^ s.phase) & 0xFFFFFF);
      moveAngle = (rng.nextDouble() * 2 - 1) * math.pi;
      moveTimer = 1.2 + rng.nextDouble() * 1.0;
    }
    final speed = params.enemySpeed;
    final candX = (s.enemy.x + math.sin(moveAngle) * speed * dt)
        .clamp(_tankRadius, kArenaWidth - _tankRadius);
    final candY = (s.enemy.y - math.cos(moveAngle) * speed * dt)
        .clamp(_tankRadius, kArenaHeight - _tankRadius * 2 - 200);
    final blocked = _collidesWithWall(candX, candY, s.walls);
    final newEnemy = s.enemy.copyWith(
      x: blocked ? s.enemy.x : candX,
      y: blocked ? s.enemy.y : candY,
      bodyAngle: moveAngle,
      turretAngle: math.atan2(
        s.player.x - s.enemy.x,
        -(s.player.y - s.enemy.y),
      ),
    );

    var enemyCooldown = s.enemyCooldown;
    final updatedProjectiles = [...s.projectiles];
    if (enemyCooldown <= 0) {
      final m = newEnemy.muzzle();
      final ang = newEnemy.turretAngle;
      updatedProjectiles.add(
        Projectile(
          x: m.x,
          y: m.y,
          vx: math.sin(ang) * _projectileSpeed,
          vy: -math.cos(ang) * _projectileSpeed,
          owner: ProjectileOwner.enemy,
        ),
      );
      enemyCooldown = params.enemyShootCooldown;
    }

    if (blocked) {
      moveTimer = 0;
    }

    return s.copyWith(
      enemy: newEnemy,
      enemyCooldown: enemyCooldown,
      enemyMoveAngle: moveAngle,
      enemyMoveTimer: moveTimer,
      projectiles: updatedProjectiles,
    );
  }

  TankBattleState _stepProjectiles(TankBattleState s, double dt) {
    final updated = <Projectile>[];
    var walls = [...s.walls];
    var score = s.score;
    var enemy = s.enemy;
    var player = s.player;
    var isOver = s.isOver;
    var isWon = s.isWon;
    double? impactX = s.lastImpactX;
    double? impactY = s.lastImpactY;
    double? impactAt = s.lastImpactAt;

    for (final raw in s.projectiles) {
      if (!raw.alive) {
        continue;
      }
      final p = raw.advance(dt);
      // out of arena
      if (p.x < 0 || p.x > kArenaWidth || p.y < 0 || p.y > kArenaHeight) {
        continue;
      }
      // wall hit
      var consumed = false;
      for (var i = 0; i < walls.length; i++) {
        final w = walls[i];
        if (w.alive && w.contains(p.x, p.y)) {
          walls[i] = w.hit();
          impactX = p.x;
          impactY = p.y;
          impactAt = s.elapsed;
          consumed = true;
          break;
        }
      }
      if (consumed) {
        continue;
      }
      // hit enemy
      if (p.owner == ProjectileOwner.player &&
          enemy.alive &&
          _circleHit(p.x, p.y, enemy.x, enemy.y, _tankRadius)) {
        score += 1;
        impactX = enemy.x;
        impactY = enemy.y;
        impactAt = s.elapsed;
        if (score >= s.targetScore) {
          isOver = true;
          isWon = true;
        } else {
          enemy = _respawnEnemy(s.phase, score);
        }
        continue;
      }
      // hit player
      if (p.owner == ProjectileOwner.enemy &&
          player.alive &&
          _circleHit(p.x, p.y, player.x, player.y, _tankRadius)) {
        impactX = player.x;
        impactY = player.y;
        impactAt = s.elapsed;
        isOver = true;
        isWon = false;
        player = player.copyWith(alive: false);
        continue;
      }
      updated.add(p);
    }

    walls = walls.where((w) => w.alive).toList();
    return s.copyWith(
      projectiles: updated,
      walls: walls,
      score: score,
      enemy: enemy,
      player: player,
      isOver: isOver,
      isWon: isWon,
      lastImpactX: impactX,
      lastImpactY: impactY,
      lastImpactAt: impactAt,
    );
  }

  Tank _respawnEnemy(int phase, int score) {
    final r = math.Random(phase * 31 + score * 17);
    final x = 60 + r.nextDouble() * (kArenaWidth - 120);
    final y = 60 + r.nextDouble() * 120;
    return Tank(x: x, y: y, bodyAngle: math.pi, turretAngle: math.pi);
  }

  bool _circleHit(double px, double py, double cx, double cy, double r) {
    final dx = px - cx;
    final dy = py - cy;
    return dx * dx + dy * dy <= r * r;
  }

  bool _collidesWithWall(double px, double py, List<Wall> walls) {
    for (final w in walls) {
      if (!w.alive) {
        continue;
      }
      final half = w.size / 2 + _tankRadius * 0.6;
      if (px > w.x - half &&
          px < w.x + half &&
          py > w.y - half &&
          py < w.y + half) {
        return true;
      }
    }
    return false;
  }
}
