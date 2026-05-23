import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:scope/features/achievements/domain/checkers/achievement_checker.dart';
import 'package:scope/features/battle/domain/models/battle_event.dart';
import 'package:scope/features/battle/domain/models/battle_outcome.dart';
import 'package:scope/features/battle/domain/models/battle_unit.dart';
import 'package:scope/features/battle/domain/services/pvp_battle_facade.dart';
import 'package:scope/features/battle/presentation/helpers/achievement_trigger_helper.dart';
import 'package:scope/features/leaderboard/domain/models/user_equipment_profile.dart';
import 'package:scope_core/layers/data/local/tables/checklist/checklist_item_type.dart';
import 'package:scope_core/utils/result.dart';

part 'pvp_battle_bloc.freezed.dart';
part 'pvp_battle_bloc_event.dart';
part 'pvp_battle_bloc_state.dart';

@injectable
class PvpBattleBloc extends Bloc<PvpBattleBlocEvent, PvpBattleBlocState> {
  PvpBattleBloc(this._facade) : super(const PvpBattleBlocState()) {
    on<PvpBattleBlocEvent>(_onEvent);
  }

  final PvpBattleFacade _facade;

  String? _opponentId;

  Future<void> _onEvent(
    PvpBattleBlocEvent event,
    Emitter<PvpBattleBlocState> emit,
  ) async {
    await event.map(
      started: (e) => _onStarted(e.opponent, e.isArenaFight, emit),
      fightStarted: (_) => _onFightStarted(emit),
      animationCompleted: (_) => _onAnimationCompleted(emit),
      encounterIntroDismissed: (_) => _onEncounterIntroDismissed(emit),
      continuePressed: (_) => _onContinuePressed(emit),
      battleExited: (_) => _onBattleExited(),
    );
  }

  Future<void> _onStarted(
    UserEquipmentProfile opponent,
    bool isArenaFight,
    Emitter<PvpBattleBlocState> emit,
  ) async {
    _opponentId = opponent.id;

    emit(
      state.copyWith(
        phase: PvpBattleBlocPhase.loading,
        isArenaFight: isArenaFight,
      ),
    );

    final result = await _facade.startPvpBattleUseCase(opponent);

    switch (result) {
      case Success(:final value):
        emit(
          state.copyWith(
            phase: PvpBattleBlocPhase.ready,
            playerUnit: value.playerAvatar,
            opponentUnit: value.opponentAvatar,
          ),
        );
      case Failure(:final message):
        emit(
          state.copyWith(
            phase: PvpBattleBlocPhase.error,
            errorMessage: message,
          ),
        );
    }
  }

  Future<void> _onFightStarted(Emitter<PvpBattleBlocState> emit) async {
    if (state.playerUnit == null || state.opponentUnit == null) {
      return;
    }

    final turnResult = _facade.runPvpFightUseCase(
      playerAvatar: state.playerUnit!,
      opponentAvatar: state.opponentUnit!,
    );

    final isVictory = turnResult.outcome?.result == BattleResult.victory;
    final numberOfTurns = turnResult.events.whereType<DamageDealt>().length;

    emit(
      state.copyWith(
        phase: PvpBattleBlocPhase.animating,
        animationQueue: turnResult.events,
        outcome: turnResult.outcome,
      ),
    );

    if (isVictory && state.isArenaFight) {
      unawaited(
        _facade.completeChecklistItemUseCase(
          ChecklistItemType.defeatPlayerInArena,
        ),
      );

      final playerLevel = state.playerUnit?.level ?? 1;
      final opponentLevel = state.opponentUnit?.level ?? 1;

      final rewardResult = await _facade.grantArenaVictoryRewardUseCase(
        playerLevel: playerLevel,
        opponentLevel: opponentLevel,
      );

      final goldEarned = switch (rewardResult) {
        Success(:final value) => value,
        Failure() => 0,
      };

      emit(
        state.copyWith(
          arenaRewardGold: goldEarned,
          arenaLevelDifference: (opponentLevel - playerLevel).clamp(0, 999),
        ),
      );
    }

    if (state.isArenaFight) {
      unawaited(
        _fireAchievementTrigger(
          AchievementTrigger.arenaFightCompleted(
            isVictory: isVictory,
            playerLevel: state.playerUnit?.level ?? 0,
            opponentLevel: state.opponentUnit?.level ?? 0,
          ),
        ),
      );
    }

    if (state.isArenaFight && _opponentId != null) {
      unawaited(
        _recordFight(
          opponentId: _opponentId!,
          isVictory: isVictory,
          numberOfTurns: numberOfTurns,
        ),
      );
    }
  }

  Future<void> _recordFight({
    required String opponentId,
    required bool isVictory,
    required int numberOfTurns,
  }) async {
    final result = await _facade.recordArenaFightUseCase(
      opponentId: opponentId,
      isVictory: isVictory,
      numberOfTurns: numberOfTurns,
    );
    switch (result) {
      case Success():
        break;
      case Failure():
        break;
    }
  }

  Future<void> _onEncounterIntroDismissed(
    Emitter<PvpBattleBlocState> emit,
  ) async {
    emit(state.copyWith(encounterIntroComplete: true));
  }

  Future<void> _onAnimationCompleted(Emitter<PvpBattleBlocState> emit) async {
    emit(
      state.copyWith(
        phase: PvpBattleBlocPhase.result,
        animationQueue: const [],
      ),
    );
  }

  Future<void> _onContinuePressed(Emitter<PvpBattleBlocState> emit) async {
    final isVictory = state.outcome?.result == BattleResult.victory;

    if (isVictory && state.isArenaFight) {
      emit(state.copyWith(phase: PvpBattleBlocPhase.victoryRewards));
    }
    // Defeat: navigation handled by the page (pops immediately)
  }

  Future<void> _onBattleExited() async {
    // Navigation handled by the page.
  }

  Future<void> _fireAchievementTrigger(AchievementTrigger trigger) async {
    await AchievementTriggerHelper.fire(
      _facade.achievementCheckService,
      trigger,
    );
  }
}
