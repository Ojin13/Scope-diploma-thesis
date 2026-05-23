import 'package:scope/features/battle/domain/engine/position_manager.dart';
import 'package:scope/features/battle/domain/models/battle_state.dart';
import 'package:scope/features/battle/domain/models/battle_unit.dart';
import 'package:scope/features/battle/domain/models/skill_definition.dart';
import 'package:scope/features/battle/domain/models/target_scope.dart';

class TargetResolver {
  TargetResolver([PositionManager? positionManager])
    : _positionManager = positionManager ?? PositionManager();

  final PositionManager _positionManager;

  List<BattleUnit> candidates({
    required BattleUnit caster,
    required SkillDefinition skillDef,
    required BattleState state,
    BattleUnit? tauntTarget,
  }) {
    final scope = skillDef.targetScope;
    switch (scope) {
      case TargetScope.selfOnly:
        return [caster];
      case TargetScope.singleFrontOnly:
      case TargetScope.singleAny:
      case TargetScope.allEnemies:
        return _positionManager.getValidTargets(
          attacker: caster,
          targetScope: scope,
          potentialTargets: _enemiesOf(caster, state),
          tauntTarget: tauntTarget,
        );
      case TargetScope.singleAlly:
      case TargetScope.allAllies:
        return _positionManager.getValidTargets(
          attacker: caster,
          targetScope: scope,
          potentialTargets: _alliesOf(caster, state),
        );
    }
  }

  // Concrete targets for a dispatched BattleAction. Single-target scopes resolve via the
  // caller-supplied targetId; multi-target and self scopes derive targets from the state and
  // ignore targetId.
  List<BattleUnit> forAction({
    required BattleUnit caster,
    required SkillDefinition skillDef,
    required BattleState state,
    required String? targetId,
  }) {
    final scope = skillDef.targetScope;
    switch (scope) {
      case TargetScope.selfOnly:
        return [caster];
      case TargetScope.allEnemies:
        return _positionManager.getValidTargets(
          attacker: caster,
          targetScope: scope,
          potentialTargets: _enemiesOf(caster, state),
        );
      case TargetScope.allAllies:
        return _positionManager.getValidTargets(
          attacker: caster,
          targetScope: scope,
          potentialTargets: _alliesOf(caster, state),
        );
      case TargetScope.singleFrontOnly:
      case TargetScope.singleAny:
      case TargetScope.singleAlly:
        if (targetId == null) {
          return const [];
        }
        final target = state.units[targetId];
        if (target == null) {
          return const [];
        }
        return [target];
    }
  }

  List<BattleUnit> _enemiesOf(BattleUnit caster, BattleState state) =>
      caster.isPlayer ? state.aliveEnemyUnits : state.alivePlayerUnits;

  List<BattleUnit> _alliesOf(BattleUnit caster, BattleState state) =>
      caster.isPlayer ? state.alivePlayerUnits : state.aliveEnemyUnits;
}
