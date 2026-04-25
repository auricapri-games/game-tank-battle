import 'package:flutter/foundation.dart';

/// A player or simulation input. Sealed-like via subclasses.
@immutable
abstract class TankMove {
  const TankMove();
}

/// The player drags the screen — vector is pixel delta in arena space.
class DragMove extends TankMove {
  const DragMove(this.dx, this.dy);

  final double dx;
  final double dy;
}

/// The player taps to fire.
class ShootMove extends TankMove {
  const ShootMove();
}

/// One animation frame elapsed (dt in seconds).
class TickMove extends TankMove {
  const TickMove(this.dt);

  final double dt;
}
