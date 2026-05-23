import 'package:flutter/foundation.dart';
import 'package:scope/features/battle/presentation/animation/battle_animation_display_state.dart';
import 'package:scope/features/battle/presentation/animation/battle_animation_orchestrator.dart';
import 'package:scope/features/battle/presentation/animation/battle_event_choreographer.dart';
import 'package:scope/features/battle/presentation/animation/battle_unit_registry.dart';

class BattleAnimationBundle {
  BattleAnimationBundle({
    required VoidCallback onStateUpdate,
    required VoidCallback onComplete,
    required bool Function() isMounted,
  }) {
    registry = BattleUnitRegistry();
    displayState = BattleAnimationDisplayState();
    choreographer = BattleEventChoreographer(displayState);
    orchestrator = BattleAnimationOrchestrator(
      registry: registry,
      displayState: displayState,
      choreographer: choreographer,
      onStateUpdate: onStateUpdate,
      onComplete: onComplete,
      isMounted: isMounted,
    );
  }

  late final BattleUnitRegistry registry;
  late final BattleAnimationDisplayState displayState;
  late final BattleEventChoreographer choreographer;
  late final BattleAnimationOrchestrator orchestrator;

  // Cancel any in-progress animation and clean up resources.
  void dispose() {
    orchestrator.cancel();
  }
}
