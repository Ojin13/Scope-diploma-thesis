import 'package:scope/features/battle/domain/models/battle_unit.dart';
import 'package:scope/features/battle/domain/models/formation_position.dart';
import 'package:scope/features/battle/domain/models/target_scope.dart';

class PositionManager {
  List<BattleUnit> getValidTargets({
    required BattleUnit attacker,
    required TargetScope targetScope,
    required List<BattleUnit> potentialTargets,
    BattleUnit? tauntTarget,
  }) {
    final aliveTargets = potentialTargets.where((u) => u.isAlive).toList();

    // Taunt override: force single-target enemy attacks to the taunting unit, but only if the
    // taunter is reachable by the attacker's target scope. A singleFrontOnly attacker cannot be
    // forced to hit a back-row taunter.
    if (tauntTarget != null &&
        tauntTarget.isAlive &&
        (targetScope == TargetScope.singleFrontOnly ||
            targetScope == TargetScope.singleAny)) {
      final reachable =
          targetScope == TargetScope.singleAny ||
          tauntTarget.position == FormationPosition.front;
      if (reachable) {
        return [tauntTarget];
      }
    }

    return switch (targetScope) {
      TargetScope.singleFrontOnly => _frontTargets(aliveTargets),
      TargetScope.singleAny => aliveTargets,
      TargetScope.allEnemies => aliveTargets,
      TargetScope.singleAlly => _allySingleTargets(attacker, aliveTargets),
      TargetScope.allAllies => _allyAllTargets(attacker, aliveTargets),
      TargetScope.selfOnly => [attacker],
    };
  }

  List<BattleUnit> _frontTargets(List<BattleUnit> aliveTargets) {
    final frontUnit = aliveTargets
        .where((u) => u.position == FormationPosition.front)
        .toList();
    if (frontUnit.isNotEmpty) {
      return frontUnit;
    }
    // Fallback: shouldn't happen with proper compression, but defensive.
    return aliveTargets.take(1).toList();
  }

  List<BattleUnit> _allySingleTargets(
    BattleUnit caster,
    List<BattleUnit> aliveUnits,
  ) {
    return aliveUnits.where((u) => u.side == caster.side).toList();
  }

  List<BattleUnit> _allyAllTargets(
    BattleUnit caster,
    List<BattleUnit> aliveUnits,
  ) {
    return aliveUnits.where((u) => u.side == caster.side).toList();
  }

  // Returns alive neighbors that unit can swap with. Neighbors are determined by adjacency in
  // the sorted alive-unit list, so front↔back are swappable when they're the only 2 alive (no
  // middle). Returns empty for enemy units (monsters cannot swap).
  List<BattleUnit> getValidSwapTargets({
    required BattleUnit unit,
    required List<BattleUnit> sideUnits,
  }) {
    if (unit.isEnemy) return [];

    final aliveAllies = sideUnits.where((u) => u.isAlive).toList()
      ..sort((a, b) => a.position.index.compareTo(b.position.index));

    final unitIndex = aliveAllies.indexWhere((u) => u.id == unit.id);
    if (unitIndex == -1) return [];

    final neighbors = <BattleUnit>[];
    if (unitIndex > 0) {
      neighbors.add(aliveAllies[unitIndex - 1]);
    }
    if (unitIndex < aliveAllies.length - 1) {
      neighbors.add(aliveAllies[unitIndex + 1]);
    }
    return neighbors;
  }

  Map<String, FormationPosition> compressFormation(
    List<BattleUnit> sideUnits,
    BattleUnit defeatedUnit,
  ) {
    final aliveUnits = sideUnits.where((u) => u.isAlive).toList()
      ..sort((a, b) => a.position.index.compareTo(b.position.index));

    final shifts = <String, FormationPosition>{};

    final targetSlots = switch (aliveUnits.length) {
      2 => [FormationPosition.front, FormationPosition.middle],
      1 => [FormationPosition.front],
      _ => <FormationPosition>[], // 0 or 3 alive → no shifts needed
    };

    for (var i = 0; i < targetSlots.length; i++) {
      final unit = aliveUnits[i];
      if (unit.position != targetSlots[i]) {
        shifts[unit.id] = targetSlots[i];
      }
    }

    return shifts;
  }

  BattleUnit? unitAtPosition(
    List<BattleUnit> sideUnits,
    FormationPosition position,
  ) {
    return sideUnits
        .where((u) => u.isAlive && u.position == position)
        .firstOrNull;
  }
}
