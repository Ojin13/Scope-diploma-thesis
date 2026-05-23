import 'package:flutter/widgets.dart';
import 'package:scope/features/battle/domain/engine/effect_system.dart';
import 'package:scope/features/battle/domain/models/battle_unit.dart';
import 'package:scope/features/battle/domain/models/timeline_entry.dart';
import 'package:scope/features/battle/presentation/models/unit_display_stats.dart';

class BattleAnimationDisplayState {
  // Effect system for computing display stats from animation-local units.
  final EffectSystem _effectSystem = EffectSystem();

  // Animation-local unit state. The orchestrator mutates this map; widgets read from it
  // instead of directly from Bloc state.
  final Map<String, BattleUnit> displayedUnits = {};

  String? highlightedUnitId;

  String? statsDisplayUnitId;

  // Animation-local timeline preview.
  List<TimelineEntry> displayedTimeline = [];

  Offset battlefieldShakeOffset = Offset.zero;

  String? battleStatusText;

  final Set<String> dyingUnitIds = {};

  // Compute UnitDisplayStats for the given unit from animation-local state.
  UnitDisplayStats? computeStatsForUnit(BattleUnit? unit) {
    if (unit == null) {
      return null;
    }
    return UnitDisplayStats.fromUnit(unit, effectSystem: _effectSystem);
  }

  // Sync displayed units from Bloc state.
  void syncFromBlocState(List<BattleUnit> allUnits) {
    displayedUnits
      ..clear()
      ..addEntries(allUnits.map((u) => MapEntry(u.id, u)));
    dyingUnitIds.clear();
  }

  // Returns units that should be visible on the battlefield. Filters out dead units unless
  // their death animation is still playing, and resolves each to its animation-local display
  // copy.
  List<BattleUnit> resolveVisibleUnits(List<BattleUnit> units) {
    return units
        .where((unit) {
          final displayed = displayedUnits[unit.id] ?? unit;
          return displayed.isAlive || dyingUnitIds.contains(unit.id);
        })
        .map((unit) => displayedUnits[unit.id] ?? unit)
        .toList();
  }
}
