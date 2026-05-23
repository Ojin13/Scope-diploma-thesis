import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:scope/features/battle/domain/engine/battle_engine.dart';
import 'package:scope/features/battle/domain/engine/effect_system.dart';
import 'package:scope/features/battle/domain/models/battle_event.dart';
import 'package:scope/features/battle/domain/models/battle_mode.dart';
import 'package:scope/features/battle/domain/models/battle_outcome.dart';
import 'package:scope/features/battle/domain/models/battle_unit.dart';
import 'package:scope/features/battle/domain/models/skill_registry.dart';
import 'package:scope/features/habits/domain/usecases/timer/grant_timer_battle_victory_usecase.dart';
import 'package:scope/features/habits/domain/usecases/timer/start_habit_timer_battle_usecase.dart';
import 'package:scope_core/utils/result.dart';

part 'habit_timer_battle_bloc.freezed.dart';
part 'habit_timer_battle_bloc_event.dart';
part 'habit_timer_battle_bloc_state.dart';

@injectable
class HabitTimerBattleBloc
    extends Bloc<HabitTimerBattleBlocEvent, HabitTimerBattleBlocState> {
  HabitTimerBattleBloc(
    this._startHabitTimerBattleUseCase,
    this._grantTimerBattleVictoryUseCase,
  ) : super(const HabitTimerBattleBlocState()) {
    on<HabitTimerBattleBlocEvent>(_onEvent);
  }

  final StartHabitTimerBattleUseCase _startHabitTimerBattleUseCase;
  final GrantTimerBattleVictoryUseCase _grantTimerBattleVictoryUseCase;
  String? _habitId;

  Future<void> _onEvent(
    HabitTimerBattleBlocEvent event,
    Emitter<HabitTimerBattleBlocState> emit,
  ) async {
    await event.map(
      started: (e) => _onStarted(e.habitId, emit),
      fightStarted: (_) => _onFightStarted(emit),
      animationCompleted: (_) => _onAnimationCompleted(emit),
    );
  }

  Future<void> _onStarted(
    String habitId,
    Emitter<HabitTimerBattleBlocState> emit,
  ) async {
    _habitId = habitId;
    emit(state.copyWith(phase: HabitTimerBattleBlocPhase.loading));

    final result = await _startHabitTimerBattleUseCase(habitId);

    switch (result) {
      case Success(:final value):
        emit(
          state.copyWith(
            phase: HabitTimerBattleBlocPhase.ready,
            playerUnit: value.playerUnit,
            enemyUnit: value.enemyUnit,
          ),
        );
      case Failure(:final message):
        emit(
          state.copyWith(
            phase: HabitTimerBattleBlocPhase.error,
            errorMessage: message,
          ),
        );
    }
  }

  Future<void> _onFightStarted(
    Emitter<HabitTimerBattleBlocState> emit,
  ) async {
    final player = state.playerUnit;
    final enemy = state.enemyUnit;
    if (player == null || enemy == null) return;

    final engine = BattleEngine(
      playerUnits: [player],
      enemyUnits: [enemy],
      effectSystem: EffectSystem(),
      skillDefinitions: SkillRegistry.all,
    );
    final turnResult = engine.executeBossPhase(
      avatar: player,
      boss: enemy,
      mode: BattleMode.arena,
    );

    emit(
      state.copyWith(
        phase: HabitTimerBattleBlocPhase.animating,
        animationQueue: turnResult.events,
        outcome: turnResult.outcome,
      ),
    );
  }

  Future<void> _onAnimationCompleted(
    Emitter<HabitTimerBattleBlocState> emit,
  ) async {
    final isVictory = state.outcome?.result == BattleResult.victory;
    var bonusXp = 0;

    if (isVictory && _habitId != null) {
      final result = await _grantTimerBattleVictoryUseCase(_habitId!);
      bonusXp = switch (result) {
        Success(:final value) => value,
        Failure() => 0,
      };
    }

    emit(
      state.copyWith(
        phase: HabitTimerBattleBlocPhase.result,
        animationQueue: const [],
        bonusXp: bonusXp,
      ),
    );
  }
}
