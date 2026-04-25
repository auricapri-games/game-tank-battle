import 'package:flutter/foundation.dart';

enum WallKind { destructible, solid }

@immutable
class Wall {
  const Wall({
    required this.x,
    required this.y,
    required this.size,
    required this.kind,
    this.hp = 2,
  });

  final double x;
  final double y;
  final double size;
  final WallKind kind;
  final int hp;

  bool get alive => hp > 0;

  Wall hit() {
    if (kind == WallKind.solid) {
      return this;
    }
    return Wall(x: x, y: y, size: size, kind: kind, hp: hp - 1);
  }

  bool contains(double px, double py) {
    final half = size / 2;
    return px >= x - half &&
        px <= x + half &&
        py >= y - half &&
        py <= y + half;
  }

  @override
  bool operator ==(Object other) =>
      other is Wall &&
      other.x == x &&
      other.y == y &&
      other.size == size &&
      other.kind == kind &&
      other.hp == hp;

  @override
  int get hashCode => Object.hash(x, y, size, kind, hp);
}
