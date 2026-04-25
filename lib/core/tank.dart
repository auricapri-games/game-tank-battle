import 'dart:math' as math;

import 'package:flutter/foundation.dart';

@immutable
class Tank {
  const Tank({
    required this.x,
    required this.y,
    required this.bodyAngle,
    required this.turretAngle,
    this.alive = true,
  });

  final double x;
  final double y;
  final double bodyAngle;
  final double turretAngle;
  final bool alive;

  Tank copyWith({
    double? x,
    double? y,
    double? bodyAngle,
    double? turretAngle,
    bool? alive,
  }) =>
      Tank(
        x: x ?? this.x,
        y: y ?? this.y,
        bodyAngle: bodyAngle ?? this.bodyAngle,
        turretAngle: turretAngle ?? this.turretAngle,
        alive: alive ?? this.alive,
      );

  /// Tip of the turret barrel — projectiles spawn here.
  ({double x, double y}) muzzle({double barrelLen = 36}) {
    final tx = x + math.sin(turretAngle) * barrelLen;
    final ty = y - math.cos(turretAngle) * barrelLen;
    return (x: tx, y: ty);
  }

  @override
  bool operator ==(Object other) =>
      other is Tank &&
      other.x == x &&
      other.y == y &&
      other.bodyAngle == bodyAngle &&
      other.turretAngle == turretAngle &&
      other.alive == alive;

  @override
  int get hashCode => Object.hash(x, y, bodyAngle, turretAngle, alive);
}
