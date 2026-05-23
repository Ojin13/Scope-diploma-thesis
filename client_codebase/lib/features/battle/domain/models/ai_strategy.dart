// Intentional abstract interface - ScoringAI implements this.
// ignore_for_file: one_member_abstracts
import 'package:scope/features/battle/domain/models/battle_action.dart';
import 'package:scope/features/battle/domain/models/battle_state.dart';
import 'package:scope/features/battle/domain/models/battle_unit.dart';

// Abstract interface for monster AI action selection. Concrete implementation: ScoringAI in
// monster_ai.dart. The engine calls selectAction on each monster's turn to get the action to
// execute.
abstract class AIStrategy {
  // Select the best action for self given the current state. When tauntTarget is provided,
  // single-target attacks must target the taunting unit.
  BattleAction selectAction(
    BattleUnit self,
    BattleState state, {
    BattleUnit? tauntTarget,
  });
}
