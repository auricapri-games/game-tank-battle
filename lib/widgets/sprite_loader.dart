import 'dart:ui' as ui;
import 'package:flutter/services.dart';

class GameSprites {
  GameSprites({
    required this.playerBody,
    required this.playerTurret,
    required this.enemyBody,
    required this.enemyTurret,
    required this.projectile,
    required this.wallSolid,
    required this.wallDestructible,
    required this.explosion,
  });

  final ui.Image playerBody;
  final ui.Image playerTurret;
  final ui.Image enemyBody;
  final ui.Image enemyTurret;
  final ui.Image projectile;
  final ui.Image wallSolid;
  final ui.Image wallDestructible;
  final ui.Image explosion;

  static Future<ui.Image> loadAsset(String path) async {
    final data = await rootBundle.load(path);
    final codec = await ui.instantiateImageCodec(data.buffer.asUint8List());
    final frame = await codec.getNextFrame();
    return frame.image;
  }

  static Future<GameSprites> load() async {
    return GameSprites(
      playerBody: await loadAsset('assets/sprites/tank_player_body.png'),
      playerTurret: await loadAsset('assets/sprites/tank_player_turret.png'),
      enemyBody: await loadAsset('assets/sprites/tank_enemy_body.png'),
      enemyTurret: await loadAsset('assets/sprites/tank_enemy_turret.png'),
      projectile: await loadAsset('assets/sprites/projectile.png'),
      wallSolid: await loadAsset('assets/sprites/wall_solid.png'),
      wallDestructible:
          await loadAsset('assets/sprites/wall_destructible.png'),
      explosion: await loadAsset('assets/sprites/explosion.png'),
    );
  }
}
