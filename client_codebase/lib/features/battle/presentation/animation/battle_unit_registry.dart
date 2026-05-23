import 'package:flutter/widgets.dart';
import 'package:scope/features/battle/presentation/animation/battle_unit_animation_controller.dart';
import 'package:scope/features/battle/presentation/animation/projectile_overlay.dart';
import 'package:scope/features/battle/presentation/animation/tendril_overlay.dart';

// Registry mapping unit IDs to their animation controllers and GlobalKeys. Handles only
// controller registration and screen-coordinate lookups. Display state (displayed units,
// timeline, highlights, etc.) lives in BattleAnimationDisplayState.
class BattleUnitRegistry {
  final Map<String, BattleUnitAnimationController> _controllers = {};

  final Map<String, GlobalKey> _keys = {};

  ProjectileOverlayState? projectileOverlay;

  TendrilOverlayState? tendrilOverlay;

  void register(
    String unitId,
    BattleUnitAnimationController controller,
    GlobalKey key,
  ) {
    _controllers[unitId] = controller;
    _keys[unitId] = key;
  }

  // Unregister a unit (called on widget dispose).
  void unregister(String unitId) {
    _controllers.remove(unitId);
    _keys.remove(unitId);
  }

  BattleUnitAnimationController? getController(String unitId) {
    return _controllers[unitId];
  }

  Offset? getUnitPosition(String unitId) {
    final key = _keys[unitId];
    if (key == null) {
      return null;
    }
    final renderObject = key.currentContext?.findRenderObject();
    if (renderObject is! RenderBox || !renderObject.hasSize) {
      return null;
    }
    final size = renderObject.size;
    return renderObject.localToGlobal(size.center(Offset.zero));
  }

  void resetAll() {
    for (final controller in _controllers.values) {
      controller.resetAnimations();
    }
  }
}
