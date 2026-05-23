import 'package:scope/features/battle/domain/engine/effect_system.dart';
import 'package:scope/features/battle/domain/models/battle_constants.dart';
import 'package:scope/features/battle/domain/models/battle_unit.dart';
import 'package:scope/features/battle/domain/models/status_effect.dart';
import 'package:scope/features/battle/domain/models/timeline_entry.dart';

class TurnManager {
  // Initialize ticksRemaining for all units at battle start. tick_cost = BASE_TICKS /
  // effective_speed for each unit. Returns a map of unitId → initial ticksRemaining.
  Map<String, double> initializeTickCosts(
    List<BattleUnit> units,
    EffectSystem effectSystem,
  ) {
    final costs = <String, double>{};
    for (final unit in units) {
      costs[unit.id] = calculateTickCost(unit, effectSystem);
    }
    return costs;
  }

  // Find the next unit to act (lowest ticksRemaining among alive units). Ties: player units
  // first, then higher speed, then ID ascending. Returns null if no alive units remain.
  BattleUnit? findNextUnit(Map<String, BattleUnit> units) {
    BattleUnit? best;

    for (final unit in units.values) {
      if (!unit.isAlive) continue;

      if (best == null) {
        best = unit;
        continue;
      }

      final cmp = _compareForNextTurn(unit, best);
      if (cmp < 0) {
        best = unit;
      }
    }

    return best;
  }

  // Compare two units for turn ordering. Returns negative if a should act before b.
  int _compareForNextTurn(BattleUnit a, BattleUnit b) {
    final tickCmp = a.ticksRemaining.compareTo(b.ticksRemaining);
    if (tickCmp != 0) return tickCmp;

    return _compareTiebreaker(a, b);
  }

  // Tiebreaker comparison when two units have the same tick value. Used both by findNextUnit
  // (after ticksRemaining comparison) and by generatePreview (after simulated tick
  // comparison). Player units go first, then higher speed first, then ID ascending.
  int _compareTiebreaker(BattleUnit a, BattleUnit b) {
    if (a.side != b.side) {
      return a.isPlayer ? -1 : 1;
    }

    // Tiebreaker 2: higher speed goes first. This preserves the original turn order when ticks
    // tie after proportional speed changes.
    final speedCmp = b.combatSheet.speedRating.compareTo(
      a.combatSheet.speedRating,
    );
    if (speedCmp != 0) return speedCmp;

    // Tiebreaker 3: unit ID ascending (determinism).
    return a.id.compareTo(b.id);
  }

  // Advance all alive units' tick counters by subtracting elapsed ticks. Returns updated units
  // map. Dead units are not modified.
  Map<String, BattleUnit> advanceTicks(
    Map<String, BattleUnit> units,
    double elapsed,
  ) {
    final updated = <String, BattleUnit>{};
    for (final entry in units.entries) {
      if (entry.value.isAlive) {
        updated[entry.key] = entry.value.copyWith(
          ticksRemaining: entry.value.ticksRemaining - elapsed,
        );
      } else {
        updated[entry.key] = entry.value;
      }
    }
    return updated;
  }

  // Calculate tick cost for a unit based on current effective speed. tick_cost = BASE_TICKS /
  // effective_speed (exact double, no rounding).
  double calculateTickCost(BattleUnit unit, EffectSystem effectSystem) {
    final speed = getEffectiveSpeed(unit, effectSystem);
    if (speed <= 0) {
      return BattleConstants.baseTicks * 10.0; // Safety fallback.
    }
    return BattleConstants.baseTicks / speed;
  }

  // Get effective speed from the derived combat sheet layer. Speed buffs/debuffs are applied
  // by EffectSystem.getEffectiveStat.
  double getEffectiveSpeed(BattleUnit unit, EffectSystem effectSystem) {
    return effectSystem.getEffectiveStat(StatType.speed, unit).toDouble();
  }

  // Recalculate ticksRemaining when a speed modifier changes (FFX formula). new_ticks =
  // old_ticks × (old_effective_speed / new_effective_speed). This preserves timeline position
  // proportionally without rounding.
  double recalculateTicksOnSpeedChange(
    double currentTicksRemaining,
    double oldEffectiveSpeed,
    double newEffectiveSpeed,
  ) {
    if (newEffectiveSpeed <= 0 || oldEffectiveSpeed <= 0) {
      return currentTicksRemaining;
    }
    return currentTicksRemaining * oldEffectiveSpeed / newEffectiveSpeed;
  }

  List<TimelineEntry> generatePreview(
    Map<String, BattleUnit> units,
    EffectSystem effectSystem, {
    int count = BattleConstants.timelinePreviewCount,
  }) {
    final simTicks = <String, double>{};
    final simUnits = <String, BattleUnit>{};
    for (final unit in units.values) {
      if (unit.isAlive) {
        simTicks[unit.id] = unit.ticksRemaining;
        simUnits[unit.id] = unit;
      }
    }

    if (simTicks.isEmpty) return const [];

    final preview = <TimelineEntry>[];
    final occurrenceCounts = <String, int>{};

    for (var i = 0; i < count; i++) {
      String? nextId;
      var lowestTicks = double.maxFinite;

      for (final entry in simTicks.entries) {
        final unit = simUnits[entry.key]!;
        final ticks = entry.value;

        if (ticks < lowestTicks ||
            (ticks == lowestTicks &&
                nextId != null &&
                _compareTiebreaker(unit, simUnits[nextId]!) < 0)) {
          lowestTicks = ticks;
          nextId = entry.key;
        }
      }

      if (nextId == null) break;

      final occurrence = occurrenceCounts[nextId] ?? 0;
      occurrenceCounts[nextId] = occurrence + 1;

      preview.add(
        TimelineEntry(
          id: '$nextId:$occurrence',
          unitId: nextId,
        ),
      );

      final unit = simUnits[nextId]!;
      final tickCost = calculateTickCost(unit, effectSystem);
      simTicks[nextId] = lowestTicks + tickCost;
    }

    return preview;
  }
}
