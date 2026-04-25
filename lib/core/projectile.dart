import 'package:flutter/foundation.dart';

enum ProjectileOwner { player, enemy }

@immutable
class Projectile {
  const Projectile({
    required this.x,
    required this.y,
    required this.vx,
    required this.vy,
    required this.owner,
    this.alive = true,
  });

  final double x;
  final double y;
  final double vx;
  final double vy;
  final ProjectileOwner owner;
  final bool alive;

  Projectile advance(double dt) =>
      Projectile(
        x: x + vx * dt,
        y: y + vy * dt,
        vx: vx,
        vy: vy,
        owner: owner,
        alive: alive,
      );

  Projectile dead() => Projectile(
        x: x,
        y: y,
        vx: vx,
        vy: vy,
        owner: owner,
        alive: false,
      );

  @override
  bool operator ==(Object other) =>
      other is Projectile &&
      other.x == x &&
      other.y == y &&
      other.vx == vx &&
      other.vy == vy &&
      other.owner == owner &&
      other.alive == alive;

  @override
  int get hashCode => Object.hash(x, y, vx, vy, owner, alive);
}
