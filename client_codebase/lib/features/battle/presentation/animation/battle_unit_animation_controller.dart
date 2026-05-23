import 'dart:async';
import 'dart:ui';

import 'package:scope/features/battle/presentation/animation/battle_animation_step.dart';
import 'package:scope/features/battle/presentation/models/battle_damage_info.dart';

// Per-unit animation handle exposed by each BattlefieldUnitSquare. The orchestrator calls
// these methods to trigger visual effects on individual units. Awaitable methods block the
// orchestrator until the animation completes; fire-and-forget methods return immediately.
abstract class BattleUnitAnimationController {
  Future<void> shake({bool isCritical = false});

  void flash(FlashType flashType);

  void showDamageNumber(BattleDamageInfo info);

  void animateHpDrain({
    required int fromHp,
    required int toHp,
    required int maxHp,
  });

  Future<void> lunge({
    required LungeType lungeType,
    required Offset? targetOffset,
  });

  Future<void> playTurnStartIndicator();

  Future<void> pulseAura(AuraType auraType);

  Future<void> playDeath();

  // Cancel all running animations and reset to idle state.
  void resetAnimations();
}
