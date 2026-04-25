# Tank Battle — sprite brief

**Strategy**: hybrid:tanks
**Palette**: halloween

## Sprites required

- tank_player_body.png 60x80 green tank from kenney tanks pack
- tank_player_turret.png 30x60 green turret rotates separately
- tank_enemy_body.png 60x80 red tank
- tank_enemy_turret.png 30x60 red turret
- projectile.png 12x16 yellow tracer
- wall_destructible.png 60x60 sandbag stack
- wall_solid.png 60x60 concrete block
- explosion.png 80x80 fire blast

## How to generate

1. Implement `scripts/gen_sprites.py` to draw each sprite via PIL.
2. Use AppColors.primary / secondary / accent / background / text — derive
   the actual hex by reading `lib/ds/app_colors.dart` (already generated
   from palette `halloween`).
3. Output PNGs to `assets/sprites/` matching the names above.
4. Run `python3 scripts/gen_sprites.py` from the repo root.

## Composition rules

- Every sprite must be ON-THEME (`halloween`). No alien colors.
- Use gradients + soft shadows where appropriate (not flat fill).
- Transparent background (RGBA) on every PNG.
- Anti-aliased edges (PIL's `draw.ellipse` etc handle this).
- Keep filesizes small (each sprite < 30KB).
