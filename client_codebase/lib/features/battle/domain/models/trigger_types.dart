import 'package:scope/features/battle/domain/models/battle_action.dart';
import 'package:scope/features/battle/domain/models/battle_state.dart';
import 'package:scope/features/battle/domain/models/battle_unit.dart';

enum TriggerType {
  // Before a unit acts. Processes DoTs, ticks effect durations, checks CC.
  turnStart,

  // After an action resolves damage. Future: on-hit effects, lifesteal.
  postDamage,

  // When a unit is killed. Future: death triggers, on-kill effects.
  onDeath,
}

class TriggerContext {
  const TriggerContext({
    required this.sourceUnit,
    required this.state,
    this.targetUnit,
    this.action,
    this.damageDealt,
  });

  final BattleUnit sourceUnit;

  final BattleState state;

  final BattleUnit? targetUnit;

  final BattleAction? action;

  final int? damageDealt;
}
