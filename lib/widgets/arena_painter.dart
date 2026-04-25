import 'dart:math' as math;
import 'dart:ui' as ui;
import 'package:flutter/material.dart';

import '../core/game_state.dart';
import '../core/projectile.dart';
import '../core/tank.dart';
import '../core/wall.dart';
import '../ds/app_colors.dart';

class ArenaPainter extends CustomPainter {
  ArenaPainter({
    required this.state,
    required this.playerBody,
    required this.playerTurret,
    required this.enemyBody,
    required this.enemyTurret,
    required this.projectile,
    required this.wallSolid,
    required this.wallDestructible,
    required this.explosion,
  });

  final TankBattleState state;
  final ui.Image playerBody;
  final ui.Image playerTurret;
  final ui.Image enemyBody;
  final ui.Image enemyTurret;
  final ui.Image projectile;
  final ui.Image wallSolid;
  final ui.Image wallDestructible;
  final ui.Image explosion;

  @override
  void paint(Canvas canvas, Size size) {
    final scaleX = size.width / kArenaWidth;
    final scaleY = size.height / kArenaHeight;
    final scale = math.min(scaleX, scaleY);
    final offsetX = (size.width - kArenaWidth * scale) / 2;
    final offsetY = (size.height - kArenaHeight * scale) / 2;
    canvas.save();
    canvas.translate(offsetX, offsetY);
    canvas.scale(scale, scale);
    _paintField(canvas);
    for (final w in state.walls) {
      _drawWall(canvas, w);
    }
    _drawTank(canvas, state.player, playerBody, playerTurret);
    if (state.enemy.alive) {
      _drawTank(canvas, state.enemy, enemyBody, enemyTurret);
    }
    for (final p in state.projectiles) {
      _drawProjectile(canvas, p);
    }
    final ix = state.lastImpactX;
    final iy = state.lastImpactY;
    final ia = state.lastImpactAt;
    if (ix != null && iy != null && ia != null) {
      _drawExplosion(canvas, ix, iy, state.elapsed - ia);
    }
    canvas.restore();
  }

  void _paintField(Canvas canvas) {
    const rect = Rect.fromLTWH(0, 0, kArenaWidth, kArenaHeight);
    final field = Paint()
      ..shader = const RadialGradient(
        center: Alignment.center,
        radius: 0.9,
        colors: [AppColors.fieldMid, AppColors.fieldDark],
      ).createShader(rect);
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, const Radius.circular(18)),
      field,
    );
    final grid = Paint()
      ..color = AppColors.secondary.withOpacity(0.12)
      ..strokeWidth = 1;
    for (var i = 1; i < 6; i++) {
      final dx = kArenaWidth * i / 6;
      canvas.drawLine(Offset(dx, 0), Offset(dx, kArenaHeight), grid);
    }
    for (var i = 1; i < 10; i++) {
      final dy = kArenaHeight * i / 10;
      canvas.drawLine(Offset(0, dy), Offset(kArenaWidth, dy), grid);
    }
    final border = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..color = AppColors.primary.withOpacity(0.55);
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect.deflate(2), const Radius.circular(16)),
      border,
    );
  }

  void _drawWall(Canvas canvas, Wall w) {
    final image = w.kind == WallKind.solid ? wallSolid : wallDestructible;
    final rect = Rect.fromCenter(
      center: Offset(w.x, w.y),
      width: w.size,
      height: w.size,
    );
    paintImage(
      canvas: canvas,
      rect: rect,
      image: image,
      fit: BoxFit.fill,
      filterQuality: FilterQuality.medium,
    );
  }

  void _drawTank(Canvas canvas, Tank t, ui.Image body, ui.Image turret) {
    canvas.save();
    canvas.translate(t.x, t.y);
    canvas.save();
    canvas.rotate(t.bodyAngle);
    paintImage(
      canvas: canvas,
      rect: const Rect.fromLTWH(-30, -40, 60, 80),
      image: body,
      fit: BoxFit.fill,
      filterQuality: FilterQuality.medium,
    );
    canvas.restore();
    canvas.rotate(t.turretAngle);
    paintImage(
      canvas: canvas,
      rect: const Rect.fromLTWH(-15, -40, 30, 60),
      image: turret,
      fit: BoxFit.fill,
      filterQuality: FilterQuality.medium,
    );
    canvas.restore();
  }

  void _drawProjectile(Canvas canvas, Projectile p) {
    final ang = math.atan2(p.vx, -p.vy);
    canvas.save();
    canvas.translate(p.x, p.y);
    canvas.rotate(ang);
    paintImage(
      canvas: canvas,
      rect: const Rect.fromLTWH(-6, -8, 12, 16),
      image: projectile,
      fit: BoxFit.fill,
      filterQuality: FilterQuality.medium,
    );
    canvas.restore();
  }

  void _drawExplosion(Canvas canvas, double x, double y, double age) {
    final t = (age / 0.4).clamp(0.0, 1.0);
    final scale = 0.6 + t * 0.6;
    final opacity = (1 - t).clamp(0.0, 1.0);
    final size = 80.0 * scale;
    final rect = Rect.fromCenter(
      center: Offset(x, y),
      width: size,
      height: size,
    );
    final paint = Paint()
      ..color = AppColors.text.withOpacity(opacity);
    canvas.saveLayer(rect, paint);
    paintImage(
      canvas: canvas,
      rect: rect,
      image: explosion,
      fit: BoxFit.fill,
      filterQuality: FilterQuality.medium,
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant ArenaPainter oldDelegate) => true;
}
