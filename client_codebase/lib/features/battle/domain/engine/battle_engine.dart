import 'dart:math';

import 'package:scope/features/battle/domain/engine/action_executor.dart';
import 'package:scope/features/battle/domain/engine/auto_battle_simulator.dart';
import 'package:scope/features/battle/domain/engine/battle_state_handle.dart';
import 'package:scope/features/battle/domain/engine/combat_resolver.dart';
import 'package:scope/features/battle/domain/engine/damage_calculator.dart';
import 'package:scope/features/battle/domain/engine/effect_system.dart';
import 'package:scope/features/battle/domain/engine/position_manager.dart';
import 'package:scope/features/battle/domain/engine/resource_manager.dart';
import 'package:scope/features/battle/domain/engine/turn_manager.dart';
import 'package:scope/features/battle/domain/models/battle_action.dart';
import 'package:scope/features/battle/domain/models/battle_event.dart';
import 'package:scope/features/battle/domain/models/battle_mode.dart';
import 'package:scope/features/battle/domain/models/battle_outcome.dart';
import 'package:scope/features/battle/domain/models/battle_state.dart';
import 'package:scope/features/battle/domain/models/battle_unit.dart';
import 'package:scope/features/battle/domain/models/skill_definition.dart';
import 'package:scope/features/battle/domain/models/status_effect.dart';
import 'package:scope/features/battle/domain/models/target_scope.dart';
import 'package:scope/features/battle/domain/models/trigger_types.dart';
import 'package:scope/features/battle/domain/models/turn_result.dart';

// Top-level battle engine orchestrator.
//
// Uses a CTB (Conditional Turn-Based) tick system: each unit has a
// BattleUnit.ticksRemaining counter. The unit with the lowest counter
// acts next. After acting, its counter resets to baseTicks / effectiveSpeed.
// Faster units get more turns - there are no rounds.
//
// Properties:
// - Pure Dart - zero Flutter imports, zero async
// - Synchronous - no I/O, no futures
// - Deterministic - same inputs + same Random seed = identical outputs
// - Immutable units - all BattleUnit instances are immutable; the
//   engine produces new instances via copyWith on each state change
//
// Delegates to:
// - ActionExecutor - action dispatch, skill execution, target resolution
// - CombatResolver - damage/heal/status application, kill processing
// - ResourceManager - skill cooldowns and charges
// - DamageCalculator - damage pipeline
// - EffectSystem - buffs, debuffs, crowd control
// - PositionManager - formation and targeting
// - TurnManager - CTB tick system and timeline preview
//
// The Bloc interacts through three methods:
// startBattle, executePlayerAction, executeBossPhase.
class BattleEngine {
  BattleEngine({
    required List<BattleUnit> playerUnits,
    required List<BattleUnit> enemyUnits,
    required this.effectSystem,
    this.skillDefinitions = const {},
    Random? random,
  }) : assert(
         playerUnits.map((u) => u.position).toSet().length ==
             playerUnits.length,
         'Player units have duplicate positions',
       ),
       assert(
         enemyUnits.map((u) => u.position).toSet().length == enemyUnits.length,
         'Enemy units have duplicate positions',
       ),
       _random = random ?? Random(),
       _state = BattleState(
         phase: BattlePhase.setup,
         units: {
           for (final u in [...playerUnits, ...enemyUnits]) u.id: u,
         },
         playerUnitIds: playerUnits.map((u) => u.id).toList(),
         enemyUnitIds: enemyUnits.map((u) => u.id).toList(),
       ) {
    _damageCalculator = DamageCalculator(
      effectSystem: effectSystem,
      random: _random,
    );
    _positionManager = PositionManager();
    _turnManager = TurnManager();

    _stateHandle = BattleStateHandle(
      getUnit: _unit,
      updateUnit: _updateUnit,
      getState: () => _state,
    );

    _combatResolver = CombatResolver(
      handle: _stateHandle,
      damageCalculator: _damageCalculator,
      effectSystem: effectSystem,
      positionManager: _positionManager,
      turnManager: _turnManager,
    );

    _resourceManager = ResourceManager(handle: _stateHandle);

    _actionExecutor = ActionExecutor(
      handle: _stateHandle,
      combatResolver: _combatResolver,
      resourceManager: _resourceManager,
      effectSystem: effectSystem,
      positionManager: _positionManager,
      skillDefinitions: skillDefinitions,
    );

    _autoBattleSimulator = AutoBattleSimulator(
      damageCalculator: _damageCalculator,
      effectSystem: effectSystem,
    );
  }

  final Random _random;

  final EffectSystem effectSystem;

  final Map<String, SkillDefinition> skillDefinitions;

  late final DamageCalculator _damageCalculator;
  late final PositionManager _positionManager;
  late final TurnManager _turnManager;
  late final BattleStateHandle _stateHandle;
  late final CombatResolver _combatResolver;
  late final ResourceManager _resourceManager;
  late final ActionExecutor _actionExecutor;
  late final AutoBattleSimulator _autoBattleSimulator;

  BattleState _state;

  BattleState get state => _state;

  List<BattleUnit> getValidTargets(TargetScope scope) {
    final activeUnit = _state.activeUnit;
    if (activeUnit == null) {
      return const [];
    }

    return switch (scope) {
      TargetScope.selfOnly => [activeUnit],
      TargetScope.allEnemies => _state.aliveEnemyUnits,
      TargetScope.allAllies => _state.alivePlayerUnits,
      TargetScope.singleFrontOnly ||
      TargetScope.singleAny => _positionManager.getValidTargets(
        attacker: activeUnit,
        targetScope: scope,
        potentialTargets: _state.aliveEnemyUnits,
      ),
      TargetScope.singleAlly => _state.alivePlayerUnits,
    };
  }

  List<BattleUnit> getValidSwapTargets() {
    final activeUnit = _state.activeUnit;
    if (activeUnit == null) {
      return const [];
    }

    return _positionManager.getValidSwapTargets(
      unit: activeUnit,
      sideUnits: _state.alivePlayerUnits,
    );
  }

  // Whether the active unit has enough charges to cast skillDef.
  bool canCastSkill(SkillDefinition skillDef) {
    final activeUnit = _state.activeUnit;
    if (activeUnit == null) {
      return false;
    }
    return !skillDef.costsCharges ||
        activeUnit.hasEnoughCharges(skillDef.chargeCost);
  }

  BattleUnit _unit(String id) => _state.units[id]!;

  void _updateUnit(BattleUnit unit) {
    _state = _state.withUpdatedUnit(unit);
  }

  // Public API

  // Initialize and start the battle. Returns the first TurnResult. Initializes tick costs for
  // all units and auto-executes any leading monster turns until a player turn or battle end.
  TurnResult startBattle() {
    final events = <BattleEvent>[];

    final allAlive = [..._state.alivePlayerUnits, ..._state.aliveEnemyUnits];
    final tickCosts = _turnManager.initializeTickCosts(
      allAlive,
      effectSystem,
    );
    for (final entry in tickCosts.entries) {
      _updateUnit(_unit(entry.key).copyWith(ticksRemaining: entry.value));
    }

    // Enter the tick-based turn loop.
    _advanceTurn(events);

    return _buildTurnResult(events);
  }

  TurnResult executePlayerAction(BattleAction action) {
    assert(
      _state.phase == BattlePhase.awaitingAction,
      'executePlayerAction called during ${_state.phase}',
    );

    final events = <BattleEvent>[];
    _updateState(phase: BattlePhase.actionExecution);
    final actionEvents = _actionExecutor.execute(action);
    events.addAll(actionEvents);

    if (!_checkBattleEnd(events)) {
      // Reset ticks FIRST (while buffs are still active), then tick effect durations. This ensures
      // the tick cost reflects the buffed speed - the buff's benefit is "baked in" before it
      // expires.
      final activeUnit = _state.activeUnit;
      if (activeUnit != null) {
        final tickCost = _turnManager.calculateTickCost(
          _unit(activeUnit.id),
          effectSystem,
        );
        _updateUnit(_unit(activeUnit.id).copyWith(ticksRemaining: tickCost));
        _tickEffectDurationsAfterAction(activeUnit.id, events);
      }

      _updateState(turnsTaken: _state.turnsTaken + 1);
      _advanceTurn(events);
    }

    return _buildTurnResult(events);
  }

  TurnResult executeBossPhase({
    required BattleUnit avatar,
    required BattleUnit boss,
    BattleMode mode = BattleMode.dungeon,
  }) {
    _updateState(phase: BattlePhase.bossPhase);

    final autoBattleResult = _autoBattleSimulator.run(
      unitA: avatar,
      unitB: boss,
      mode: mode,
    );

    final result = !autoBattleResult.unitB.isAlive
        ? BattleResult.victory
        : BattleResult.defeat;
    final outcome = _createOutcome(result);
    autoBattleResult.events.add(BattleEnded(outcome: outcome));

    _updateState(
      phase: result == BattleResult.victory
          ? BattlePhase.victory
          : BattlePhase.defeat,
    );

    return TurnResult(
      newState: _state,
      events: autoBattleResult.events,
      battleEnded: true,
      timelinePreview: const [],
      outcome: outcome,
    );
  }

  // CTB Turn Loop

  // Core turn loop using the CTB tick system. Auto-executes monster turns until reaching a
  // player turn (pauses at BattlePhase.awaitingAction) or battle end.
  void _advanceTurn(List<BattleEvent> events) {
    while (true) {
      final nextUnit = _turnManager.findNextUnit(_state.units);
      if (nextUnit == null) return; // No alive units - shouldn't happen.

      final elapsed = nextUnit.ticksRemaining;
      if (elapsed > 0) {
        _state = _state.copyWith(
          units: _turnManager.advanceTicks(_state.units, elapsed),
          totalTicksElapsed: _state.totalTicksElapsed + elapsed,
        );
      }

      _updateState(
        phase: BattlePhase.turnStart,
        activeUnitId: nextUnit.id,
      );
      final activeUnit = _unit(nextUnit.id);
      events.add(TurnStarted(unitId: activeUnit.id));

      final turnStartEvents = effectSystem.resolveTriggers(
        TriggerType.turnStart,
        TriggerContext(sourceUnit: activeUnit, state: _state),
      );
      events.addAll(turnStartEvents);

      _resourceManager.tickSkillCooldowns(activeUnit);

      if (effectSystem.shouldSkipTurn(activeUnit)) {
        final reason = effectSystem.getSkipReason(activeUnit);
        events.add(TurnSkipped(unitId: activeUnit.id, reason: reason));

        final updatedEffects = activeUnit.activeEffects
            .where((e) => e.category != EffectCategory.crowdControl)
            .toList();
        _updateUnit(activeUnit.copyWith(activeEffects: updatedEffects));

        // Reset ticks first (while buffs active), then tick durations.
        final tickCost = _turnManager.calculateTickCost(
          _unit(activeUnit.id),
          effectSystem,
        );
        _updateUnit(_unit(activeUnit.id).copyWith(ticksRemaining: tickCost));
        _tickEffectDurationsAfterAction(activeUnit.id, events);
        _updateState(turnsTaken: _state.turnsTaken + 1);

        continue;
      }

      // Emit timeline preview so the UI can update during animation.
      _combatResolver.lastPreview = _turnManager.generatePreview(
        _state.units,
        effectSystem,
      );
      events.add(TimelineChanged(preview: _combatResolver.lastPreview));

      if (activeUnit.gainsTurnStartCharges) {
        _resourceManager.grantTurnStartCharges(activeUnit, events);
      }

      if (activeUnit.isAIControlled) {
        final tauntTarget = effectSystem.getTauntTarget(
          _state.alivePlayerUnits,
        );
        final aiAction = activeUnit.aiStrategy!.selectAction(
          activeUnit,
          _state,
          tauntTarget: tauntTarget,
        );
        _updateState(phase: BattlePhase.actionExecution);
        final actionEvents = _actionExecutor.execute(aiAction);
        events.addAll(actionEvents);

        // Reset ticks FIRST (while buffs still active), then tick durations.
        final tickCost = _turnManager.calculateTickCost(
          _unit(activeUnit.id),
          effectSystem,
        );
        _updateUnit(_unit(activeUnit.id).copyWith(ticksRemaining: tickCost));
        _tickEffectDurationsAfterAction(activeUnit.id, events);
        _updateState(turnsTaken: _state.turnsTaken + 1);

        if (_checkBattleEnd(events)) return;
        continue;
      } else {
        _updateState(phase: BattlePhase.awaitingAction);
        return;
      }
    }
  }

  // Win/Lose Check

  // Check if the battle should end. Returns true if ended.
  bool _checkBattleEnd(List<BattleEvent> events) {
    final allPlayersDead = _state.alivePlayerUnits.isEmpty;
    final allEnemiesDead = _state.aliveEnemyUnits.isEmpty;

    if (!allPlayersDead && !allEnemiesDead) return false;

    final result = allEnemiesDead ? BattleResult.victory : BattleResult.defeat;
    final outcome = _createOutcome(result);
    events.add(BattleEnded(outcome: outcome));
    _updateState(
      phase: result == BattleResult.victory
          ? BattlePhase.victory
          : BattlePhase.defeat,
    );
    return true;
  }

  void _updateState({
    BattlePhase? phase,
    String? activeUnitId,
    int? turnsTaken,
    double? totalTicksElapsed,
  }) {
    _state = _state.copyWith(
      phase: phase,
      activeUnitId: activeUnitId,
      turnsTaken: turnsTaken,
      totalTicksElapsed: totalTicksElapsed,
    );
  }

  BattleOutcome _createOutcome(BattleResult result) {
    return BattleOutcome(
      result: result,
      survivors: _state.alivePlayerUnits
          .map(
            (u) => SurvivorInfo(
              unitId: u.id,
              sourceEntityId: u.sourceEntityId,
              remainingHpPercent: u.currentHp / u.maxHp,
            ),
          )
          .toList(),
    );
  }

  void _tickEffectDurationsAfterAction(
    String unitId,
    List<BattleEvent> events,
  ) {
    final unit = _unit(unitId);
    final tickResult = effectSystem.tickUnitDurations(unit);
    events.addAll(tickResult.events);

    if (tickResult.updatedUnit != null) {
      _updateUnit(tickResult.updatedUnit!);

      // A vitality effect may have expired - sync maxHp and currentHp.
      final hadVitalityEffect = unit.activeEffects.any(
        (e) => e.statTarget == StatType.vitality,
      );
      if (hadVitalityEffect) {
        _combatResolver.recalculateMaxHpIfNeeded(unitId);
      }
    }
  }

  TurnResult _buildTurnResult(List<BattleEvent> events) {
    final isBattleOver =
        _state.phase == BattlePhase.victory ||
        _state.phase == BattlePhase.defeat;

    return TurnResult(
      newState: _state,
      events: events,
      battleEnded: isBattleOver,
      timelinePreview: isBattleOver ? const [] : _combatResolver.lastPreview,
      outcome: isBattleOver
          ? _createOutcome(
              _state.phase == BattlePhase.victory
                  ? BattleResult.victory
                  : BattleResult.defeat,
            )
          : null,
    );
  }
}
