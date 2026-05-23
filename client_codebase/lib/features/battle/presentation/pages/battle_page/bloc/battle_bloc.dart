import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:scope/app/services/snackbar_service.dart';
import 'package:scope/features/achievements/domain/checkers/achievement_checker.dart';
import 'package:scope/features/adventure_board/domain/usecases/dto/complete_adventure_quest_dto.dart';
import 'package:scope/features/adventure_board/domain/usecases/dto/start_adventure_battle_dto.dart';
import 'package:scope/features/battle/domain/engine/soldier_ai.dart';
import 'package:scope/features/battle/domain/models/battle_action.dart';
import 'package:scope/features/battle/domain/models/battle_event.dart';
import 'package:scope/features/battle/domain/models/battle_outcome.dart';
import 'package:scope/features/battle/domain/models/battle_rewards.dart';
import 'package:scope/features/battle/domain/models/battle_state.dart';
import 'package:scope/features/battle/domain/models/battle_unit.dart';
import 'package:scope/features/battle/domain/models/skill_definition.dart';
import 'package:scope/features/battle/domain/models/skill_registry.dart';
import 'package:scope/features/battle/domain/models/target_scope.dart';
import 'package:scope/features/battle/domain/models/timeline_entry.dart';
import 'package:scope/features/battle/domain/models/turn_result.dart';
import 'package:scope/features/battle/domain/services/battle_facade.dart';
import 'package:scope/features/battle/domain/usecases/crud/start_battle_usecase.dart';
import 'package:scope/features/battle/domain/usecases/dto/battle_rewards_dto.dart';
import 'package:scope/features/battle/domain/usecases/dto/boss_phase_dto.dart';
import 'package:scope/features/battle/domain/usecases/dto/start_battle_dto.dart';
import 'package:scope/features/battle/presentation/helpers/achievement_trigger_helper.dart';
import 'package:scope_core/scope_core.dart';

part 'battle_bloc.freezed.dart';
part 'battle_bloc_event.dart';
part 'battle_bloc_state.dart';

@injectable
class BattleBloc extends Bloc<BattleBlocEvent, BattleBlocState> {
  BattleBloc({
    required BattleFacade battleFacade,
    required SnackBarService snackBarService,
    required SoldierAIStrategy soldierAI,
  }) : _facade = battleFacade,
       _snackBarService = snackBarService,
       _soldierAI = soldierAI,
       super(BattleBlocState.initial()) {
    on<BattleBlocEvent>(_onEvent);
  }

  final BattleFacade _facade;
  final SnackBarService _snackBarService;
  final SoldierAIStrategy _soldierAI;

  BattleSession? _session;

  StartBattleDto? _startDto;

  Future<void> _onEvent(
    BattleBlocEvent event,
    Emitter<BattleBlocState> emit,
  ) async {
    await event.map(
      battleStarted: (e) => _onBattleStarted(e, emit),
      adventureBattleStarted: (e) => _onAdventureBattleStarted(e, emit),
      playerActionSelected: (e) => _onPlayerActionSelected(e, emit),
      animationCompleted: (e) => _onAnimationCompleted(e, emit),
      bossPhaseStarted: (e) => _onBossPhaseStarted(e, emit),
      swapModeToggled: (e) => _onSwapModeToggled(e, emit),
      battleExited: (e) => _onBattleExited(e, emit),
      battleForfeited: (e) => _onBattleForfeited(e, emit),
      skillSelected: (e) => _onSkillSelected(e, emit),
      skillTargetSelected: (e) => _onSkillTargetSelected(e, emit),
      skillCancelled: (e) => _onSkillCancelled(e, emit),
      skillConfirmed: (e) => _onSkillConfirmed(e, emit),
      skipModeToggled: (e) => _onSkipModeToggled(e, emit),
      skipTurnSelected: (e) => _onSkipTurnSelected(e, emit),
      unitTapped: (e) => _onUnitTapped(e, emit),
      inspectedSkillSelected: (e) => _onInspectedSkillSelected(e, emit),
      startCtaDismissed: (e) => _onStartCtaDismissed(e, emit),
      animationQueueStarted: (e) => _onAnimationQueueStarted(e, emit),
      autoBattleToggled: (e) => _onAutoBattleToggled(e, emit),
    );
  }

  Future<void> _onBattleStarted(
    _BattleStartedEvent event,
    Emitter<BattleBlocState> emit,
  ) async {
    _startDto = event.dto;

    final result = await _facade.startBattleUseCase.call(event.dto);

    switch (result) {
      case Success(value: final session):
        _session = session;
        emit(state.copyWith(questImagePath: session.questImagePath));
        _initializeSoldierPhase(session, emit);
      case Failure():
        _emitError(emit, 'Failed to start battle. Please try again.');
    }
  }

  Future<void> _onAdventureBattleStarted(
    _AdventureBattleStartedEvent event,
    Emitter<BattleBlocState> emit,
  ) async {
    final result = await _facade.startAdventureBattleUseCase.call(event.dto);

    switch (result) {
      case Success(value: final session):
        _session = session;

        if (!session.hasSoldierPhase) {
          emit(
            state.copyWith(
              phase: BattleBlocPhase.bossPhase,
              animationQueue: const [],
              questImagePath: session.questImagePath,
            ),
          );
        } else {
          emit(state.copyWith(questImagePath: session.questImagePath));
          _initializeSoldierPhase(session, emit);
        }
      case Failure():
        _emitError(emit, 'Failed to start battle. Please try again.');
    }
  }

  Future<void> _onPlayerActionSelected(
    _PlayerActionSelectedEvent event,
    Emitter<BattleBlocState> emit,
  ) async {
    if (_session == null) return;

    final turnResult = _session!.engine.executePlayerAction(event.action);
    _emitFromTurnResult(turnResult, emit);
  }

  Future<void> _onAnimationCompleted(
    _AnimationCompletedEvent event,
    Emitter<BattleBlocState> emit,
  ) async {
    if (_session == null) return;

    if (state.phase == BattleBlocPhase.bossPhase) {
      if (state.outcome?.result == BattleResult.victory &&
          state.rewards == null) {
        final rewards = await _computeAndApplyRewards();
        emit(state.copyWith(animationQueue: const [], rewards: rewards));
      } else {
        emit(state.copyWith(animationQueue: const []));
      }
      return;
    }

    final engineState = _session!.engine.state;

    switch (engineState.phase) {
      case BattlePhase.defeat:
        _emitBattleEnd(engineState, emit, BattleBlocPhase.result);
      case BattlePhase.victory:
        _fireVictoryAchievements(engineState: engineState);
        if (_session!.hasBossPhase) {
          _emitBattleEnd(engineState, emit, BattleBlocPhase.bossPhase);
        } else {
          final rewards = await _computeAndApplyRewards();
          emit(
            state.copyWith(
              phase: BattleBlocPhase.result,
              playerUnits: engineState.playerUnits,
              enemyUnits: engineState.enemyUnits,
              animationQueue: const [],
              rewards: rewards,
            ),
          );
        }
      case BattlePhase.awaitingAction:
        _emitAwaitingInput(engineState, emit);
      // Intermediate engine phases - never observed by the bloc.
      case BattlePhase.setup:
      case BattlePhase.turnStart:
      case BattlePhase.actionExecution:
      case BattlePhase.turnEnd:
      case BattlePhase.bossPhase:
        break;
    }
  }

  Future<void> _onBossPhaseStarted(
    _BossPhaseStartedEvent event,
    Emitter<BattleBlocState> emit,
  ) async {
    if (_session == null) return;

    final session = _session!;
    final bossConfig = session.bossMonster;
    if (bossConfig == null) {
      emit(state.copyWith(phase: BattleBlocPhase.result));
      return;
    }

    final bossPhaseResult = await _facade.startBossPhaseUseCase.call(
      BossPhaseDto(
        engine: session.engine,
        bossMonster: bossConfig,
        bossLevel: session.bossLevel!,
        currentUser: session.currentUser,
        bossPowerScalar: session.bossPowerScalar,
        realLifeStats: session.realLifeStats,
      ),
    );

    if (bossPhaseResult.turnResult.outcome?.result == BattleResult.victory) {
      _fireVictoryAchievements(
        engineState: _session!.engine.state,
        isBossPhaseVictory: true,
        bossPhaseEvents: bossPhaseResult.turnResult.events,
        avatarUnitId: bossPhaseResult.avatarUnit.id,
      );
    }

    emit(
      state.copyWith(
        phase: BattleBlocPhase.bossPhase,
        animationQueue: bossPhaseResult.turnResult.events,
        outcome: bossPhaseResult.turnResult.outcome,
        bossUnit: bossPhaseResult.bossUnit,
        avatarUnit: bossPhaseResult.avatarUnit,
      ),
    );
  }

  Future<void> _onSwapModeToggled(
    _SwapModeToggledEvent event,
    Emitter<BattleBlocState> emit,
  ) async {
    if (state.phase != BattleBlocPhase.awaitingInput) return;
    emit(
      state.copyWith(
        isSwapMode: !state.isSwapMode,
        selectedSkillId: null,
        skillPendingConfirmation: false,
        isSkipSelected: false,
        isAutoBattleEnabled: false,
      ),
    );
  }

  Future<void> _onBattleExited(
    _BattleExitedEvent event,
    Emitter<BattleBlocState> emit,
  ) async {
    if (state.outcome == null) return;

    // Victory rewards are already computed and persisted at battle-end. Only handle defeat
    // side-effects here (on Continue tap).
    if (state.outcome!.result == BattleResult.victory) return;

    if (_session?.adventureQuest != null) {
      final result = await _facade.completeAdventureQuestUseCase.call(
        CompleteAdventureQuestDto(
          quest: _session!.adventureQuest!,
          isVictory: false,
        ),
      );

      switch (result) {
        case Success():
          break;
        case Failure():
          _snackBarService.showSnackBar(
            message: 'Failed to save battle results.',
            type: SnackBarType.error,
          );
      }
      return;
    }

    if (_startDto == null) return;

    final result = await _facade.applyBattleRewardsUseCase.call(
      BattleRewardsDto(
        outcome: state.outcome!,
        dungeonId: _startDto!.dungeonId,
      ),
    );

    switch (result) {
      case Success():
        break;
      case Failure():
        _snackBarService.showSnackBar(
          message: 'Failed to save battle results.',
          type: SnackBarType.error,
        );
    }
  }

  Future<void> _onBattleForfeited(
    _BattleForfeitedEvent event,
    Emitter<BattleBlocState> emit,
  ) async {
    if (_session?.adventureQuest != null) {
      final result = await _facade.completeAdventureQuestUseCase.call(
        CompleteAdventureQuestDto(
          quest: _session!.adventureQuest!,
          isVictory: false,
        ),
      );

      switch (result) {
        case Success():
          break;
        case Failure():
          _snackBarService.showSnackBar(
            message: 'Failed to save battle results.',
            type: SnackBarType.error,
          );
      }
      return;
    }

    if (_startDto == null) return;

    final result = await _facade.applyBattleRewardsUseCase.call(
      BattleRewardsDto(
        outcome: const BattleOutcome(
          result: BattleResult.defeat,
          survivors: [],
        ),
        dungeonId: _startDto!.dungeonId,
      ),
    );

    switch (result) {
      case Success():
        break;
      case Failure():
        break;
    }
  }

  Future<void> _onSkillSelected(
    _SkillSelectedEvent event,
    Emitter<BattleBlocState> emit,
  ) async {
    if (_session == null || state.phase != BattleBlocPhase.awaitingInput) {
      return;
    }

    final skillDef = SkillRegistry.all[event.skillId];
    if (skillDef == null) return;

    final activeUnit = state.activeUnit;
    if (activeUnit == null) return;

    final engine = _session!.engine;

    if (!engine.canCastSkill(skillDef)) {
      emit(
        state.copyWith(
          selectedSkillId: event.skillId,
          skillPendingConfirmation: false,
          validTargets: const [],
          isSwapMode: false,
          isSkipSelected: false,
          isAutoBattleEnabled: false,
        ),
      );
      return;
    }

    final isAutoTarget =
        skillDef.targetScope == TargetScope.selfOnly ||
        skillDef.targetScope == TargetScope.allEnemies ||
        skillDef.targetScope == TargetScope.allAllies;

    emit(
      state.copyWith(
        selectedSkillId: event.skillId,
        skillPendingConfirmation: isAutoTarget,
        validTargets: isAutoTarget
            ? const []
            : engine.getValidTargets(skillDef.targetScope),
        isSwapMode: false,
        isSkipSelected: false,
        isAutoBattleEnabled: false,
      ),
    );
  }

  Future<void> _onSkillTargetSelected(
    _SkillTargetSelectedEvent event,
    Emitter<BattleBlocState> emit,
  ) async {
    if (_session == null || state.selectedSkillId == null) return;

    // Guard: only execute usable skills (ignore view-only selections).
    final skillDef = SkillRegistry.all[state.selectedSkillId];
    if (skillDef == null) return;
    if (state.activeUnit == null) return;
    if (!_session!.engine.canCastSkill(skillDef)) return;

    final action = BattleAction(
      sourceId: state.activeUnit!.id,
      type: ActionType.useSkill,
      skillId: state.selectedSkillId,
      targetId: event.targetId,
    );

    final turnResult = _session!.engine.executePlayerAction(action);
    _emitFromTurnResult(turnResult, emit);
  }

  Future<void> _onSkillCancelled(
    _SkillCancelledEvent event,
    Emitter<BattleBlocState> emit,
  ) async {
    if (_session == null || state.phase != BattleBlocPhase.awaitingInput) {
      return;
    }

    _emitAwaitingInput(_session!.engine.state, emit);
  }

  Future<void> _onSkillConfirmed(
    _SkillConfirmedEvent event,
    Emitter<BattleBlocState> emit,
  ) async {
    if (_session == null || state.selectedSkillId == null) return;
    if (!state.skillPendingConfirmation) return;

    final action = BattleAction(
      sourceId: state.activeUnit!.id,
      type: ActionType.useSkill,
      skillId: state.selectedSkillId,
    );
    final turnResult = _session!.engine.executePlayerAction(action);
    _emitFromTurnResult(turnResult, emit);
  }

  Future<void> _onSkipModeToggled(
    _SkipModeToggledEvent event,
    Emitter<BattleBlocState> emit,
  ) async {
    if (state.phase != BattleBlocPhase.awaitingInput) return;

    if (state.isSkipSelected) {
      emit(state.copyWith(isSkipSelected: false, isAutoBattleEnabled: false));
    } else {
      emit(
        state.copyWith(
          isSkipSelected: true,
          selectedSkillId: null,
          skillPendingConfirmation: false,
          isSwapMode: false,
          isAutoBattleEnabled: false,
        ),
      );
    }
  }

  Future<void> _onSkipTurnSelected(
    _SkipTurnSelectedEvent event,
    Emitter<BattleBlocState> emit,
  ) async {
    if (_session == null || state.phase != BattleBlocPhase.awaitingInput) {
      return;
    }

    final activeUnit = state.activeUnit;
    if (activeUnit == null) return;

    final action = BattleAction(
      sourceId: activeUnit.id,
      type: ActionType.skipTurn,
    );

    final turnResult = _session!.engine.executePlayerAction(action);
    _emitFromTurnResult(turnResult, emit);
  }

  Future<void> _onUnitTapped(
    _UnitTappedEvent event,
    Emitter<BattleBlocState> emit,
  ) async {
    if (state.phase != BattleBlocPhase.awaitingInput) return;

    if (state.isSwapMode) {
      if (state.validSwapTargets.any((u) => u.id == event.unitId)) {
        final action = BattleAction(
          sourceId: state.activeUnit!.id,
          type: ActionType.swap,
          targetId: event.unitId,
        );
        add(BattleBlocEvent.playerActionSelected(action: action));
      }
      return;
    }

    if (state.selectedSkillId != null && state.validTargets.isNotEmpty) {
      if (state.validTargets.any((u) => u.id == event.unitId)) {
        add(BattleBlocEvent.skillTargetSelected(targetId: event.unitId));
      }
      return;
    }

    // Tapped the active unit: clear inspection and cancel skill.
    if (event.unitId == state.activeUnit?.id) {
      emit(
        state.copyWith(
          inspectedUnitId: null,
          inspectedUnitSkills: const [],
          inspectedSelectedSkillId: null,
        ),
      );
      if (state.selectedSkillId != null) {
        add(const BattleBlocEvent.skillCancelled());
      }
      return;
    }

    final allUnits = [...state.playerUnits, ...state.enemyUnits];
    final inspectedUnit = allUnits
        .where((u) => u.id == event.unitId)
        .firstOrNull;
    final skills = inspectedUnit?.soldierClassType != null
        ? SkillRegistry.byClass[inspectedUnit!.soldierClassType] ?? const []
        : const <SkillDefinition>[];

    emit(
      state.copyWith(
        inspectedUnitId: event.unitId,
        inspectedUnitSkills: skills,
        inspectedSelectedSkillId: null,
      ),
    );
    if (state.selectedSkillId != null) {
      add(const BattleBlocEvent.skillCancelled());
    }
  }

  Future<void> _onInspectedSkillSelected(
    _InspectedSkillSelectedEvent event,
    Emitter<BattleBlocState> emit,
  ) async {
    emit(
      state.copyWith(
        inspectedSelectedSkillId:
            state.inspectedSelectedSkillId == event.skillId
            ? null
            : event.skillId,
      ),
    );
  }

  Future<void> _onStartCtaDismissed(
    _StartCtaDismissedEvent event,
    Emitter<BattleBlocState> emit,
  ) async {
    emit(state.copyWith(showStartCta: false));
  }

  Future<void> _onAnimationQueueStarted(
    _AnimationQueueStartedEvent event,
    Emitter<BattleBlocState> emit,
  ) async {
    emit(state.copyWith(animationQueueStarted: true));
  }

  Future<void> _onAutoBattleToggled(
    _AutoBattleToggledEvent event,
    Emitter<BattleBlocState> emit,
  ) async {
    final next = !state.isAutoBattleEnabled;
    emit(state.copyWith(isAutoBattleEnabled: next));

    // Kick off an AI action immediately if we're currently waiting on the player. When off,
    // nothing to do - the next awaiting-input tick will pause normally.
    if (next &&
        state.phase == BattleBlocPhase.awaitingInput &&
        _session != null &&
        state.activeUnit != null) {
      final action = _soldierAI.selectAction(_session!.engine);
      add(BattleBlocEvent.playerActionSelected(action: action));
    }
  }

  Future<BattleRewards?> _computeAndApplyRewards() async {
    if (_session?.adventureQuest != null) {
      final result = await _facade.completeAdventureQuestUseCase.call(
        CompleteAdventureQuestDto(
          quest: _session!.adventureQuest!,
          isVictory: true,
        ),
      );

      switch (result) {
        case Success(:final value):
          return value;
        case Failure():
          _snackBarService.showSnackBar(
            message: 'Failed to save battle results.',
            type: SnackBarType.error,
          );
          return null;
      }
    }

    if (_startDto != null) {
      final result = await _facade.applyBattleRewardsUseCase.call(
        BattleRewardsDto(
          outcome: state.outcome!,
          dungeonId: _startDto!.dungeonId,
        ),
      );

      switch (result) {
        case Success(:final value):
          return value;
        case Failure():
          _snackBarService.showSnackBar(
            message: 'Failed to save battle results.',
            type: SnackBarType.error,
          );
          return null;
      }
    }

    return null;
  }

  void _fireVictoryAchievements({
    required BattleState engineState,
    bool isBossPhaseVictory = false,
    List<BattleEvent>? bossPhaseEvents,
    String? avatarUnitId,
  }) {
    if (!isBossPhaseVictory && _session!.hasBossPhase) {
      final aliveSoldiers = engineState.playerUnits
          .where((u) => u.isAlive)
          .toList();
      final lowestHpPercent = aliveSoldiers.isEmpty
          ? 0.0
          : aliveSoldiers
                .map((u) => u.currentHp / u.maxHp)
                .reduce((a, b) => a < b ? a : b);
      unawaited(
        _fireAchievementTrigger(
          AchievementTrigger.soldierPhaseCompleted(
            isVictory: true,
            survivingSoldierCount: aliveSoldiers.length,
            initialSoldierCount: state.initialPlayerUnitCount,
            lowestSurvivorHpPercent: lowestHpPercent,
          ),
        ),
      );
      return;
    }

    unawaited(
      _fireAchievementTrigger(
        AchievementTrigger.battleCompleted(
          isVictory: true,
          events: isBossPhaseVictory
              ? bossPhaseEvents!
              : List.of(state.allBattleEvents),
          initialPlayerUnitCount: isBossPhaseVictory
              ? 1
              : state.initialPlayerUnitCount,
          hasBossPhase: isBossPhaseVictory,
          avatarUnitId: avatarUnitId,
        ),
      ),
    );
  }

  Future<void> _fireAchievementTrigger(AchievementTrigger trigger) async {
    await AchievementTriggerHelper.fire(
      _facade.achievementCheckService,
      trigger,
    );
  }

  void _initializeSoldierPhase(
    BattleSession session,
    Emitter<BattleBlocState> emit,
  ) {
    final initialPlayerUnits = session.engine.state.playerUnits;
    final initialEnemyUnits = session.engine.state.enemyUnits;

    emit(
      state.copyWith(
        allBattleEvents: const [],
        initialPlayerUnitCount: initialPlayerUnits.length,
      ),
    );

    final turnResult = session.engine.startBattle();

    _emitFromTurnResult(
      turnResult,
      emit,
      initialPlayerUnits: initialPlayerUnits,
      initialEnemyUnits: initialEnemyUnits,
    );
  }

  void _emitBattleEnd(
    BattleState engineState,
    Emitter<BattleBlocState> emit,
    BattleBlocPhase phase,
  ) {
    emit(
      state.copyWith(
        phase: phase,
        playerUnits: engineState.playerUnits,
        enemyUnits: engineState.enemyUnits,
        animationQueue: const [],
      ),
    );
  }

  void _emitError(Emitter<BattleBlocState> emit, String message) {
    emit(
      state.copyWith(
        phase: BattleBlocPhase.error,
        errorMessage: message,
      ),
    );
  }

  void _emitFromTurnResult(
    TurnResult turnResult,
    Emitter<BattleBlocState> emit, {
    List<BattleUnit>? initialPlayerUnits,
    List<BattleUnit>? initialEnemyUnits,
  }) {
    if (turnResult.events.isNotEmpty) {
      emit(
        state.copyWith(
          phase: BattleBlocPhase.animating,
          playerUnits: initialPlayerUnits ?? state.playerUnits,
          enemyUnits: initialEnemyUnits ?? state.enemyUnits,
          timelinePreview: turnResult.timelinePreview,
          animationQueue: turnResult.events,
          outcome: turnResult.outcome,
          selectedSkillId: null,
          skillPendingConfirmation: false,
          allBattleEvents: [
            ...state.allBattleEvents,
            ...turnResult.events,
          ],
        ),
      );
    } else if (turnResult.newState.phase == BattlePhase.awaitingAction) {
      _emitAwaitingInput(turnResult.newState, emit);
    }
  }

  void _emitAwaitingInput(
    BattleState engineState,
    Emitter<BattleBlocState> emit,
  ) {
    final activeUnit = engineState.activeUnit;
    if (activeUnit == null || _session == null) return;

    final engine = _session!.engine;
    // Default target highlight uses the unit's basic-attack scope - the same skill the user
    // dispatches when they don't select anything else.
    final basicAttack = SkillRegistry.basicAttackForSkillIds(
      activeUnit.skillIds,
    );
    final defaultScope =
        basicAttack?.targetScope ?? TargetScope.singleFrontOnly;
    final validTargets = engine.getValidTargets(defaultScope);
    final validSwapTargets = engine.getValidSwapTargets();

    final allSkills = <SkillDefinition>[];
    for (final skillId in activeUnit.skillIds) {
      final skillDef = SkillRegistry.all[skillId];
      if (skillDef == null) continue;
      allSkills.add(skillDef);
    }

    emit(
      state.copyWith(
        phase: BattleBlocPhase.awaitingInput,
        activeUnit: activeUnit,
        validTargets: validTargets,
        validSwapTargets: validSwapTargets,
        isSwapMode: false,
        playerUnits: engineState.playerUnits,
        enemyUnits: engineState.enemyUnits,
        animationQueue: const [],
        selectedSkillId: null,
        skillPendingConfirmation: false,
        isSkipSelected: false,
        availableSkills: allSkills,
        inspectedUnitId: null,
        inspectedUnitSkills: const [],
        inspectedSelectedSkillId: null,
      ),
    );

    if (state.isAutoBattleEnabled) {
      final action = _soldierAI.selectAction(engine);
      add(BattleBlocEvent.playerActionSelected(action: action));
    }
  }
}
