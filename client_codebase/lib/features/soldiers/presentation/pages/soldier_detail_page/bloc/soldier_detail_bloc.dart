import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:scope/app/services/snackbar_service.dart';
import 'package:scope/features/battle/domain/models/class_combat_profile.dart';
import 'package:scope/features/battle/domain/models/skill_registry.dart';
import 'package:scope/features/battle/domain/services/stat_allocation_projection_service.dart';
import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope/features/habits/domain/services/habit_facade.dart';
import 'package:scope/features/soldiers/domain/models/soldier.dart';
import 'package:scope/features/soldiers/domain/services/soldier_facade.dart';
import 'package:scope/features/soldiers/domain/services/soldier_stats_service.dart';
import 'package:scope/features/soldiers/domain/usecases/dto/soldier_update_dto.dart';
import 'package:scope/features/soldiers/domain/usecases/dto/stat_allocation_dto.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

part 'soldier_detail_bloc.freezed.dart';
part 'soldier_detail_bloc_event.dart';
part 'soldier_detail_bloc_state.dart';

@injectable
class SoldierDetailBloc
    extends Bloc<SoldierDetailBlocEvent, SoldierDetailBlocState> {
  SoldierDetailBloc({
    required HabitFacade habitFacade,
    required SoldierFacade soldierFacade,
    required SnackBarService snackBarService,
    required StatAllocationProjectionService projectionService,
  }) : _habitFacade = habitFacade,
       _soldierFacade = soldierFacade,
       _snackBarService = snackBarService,
       _projectionService = projectionService,
       super(const SoldierDetailBlocState()) {
    on<SoldierDetailBlocEvent>(_onEvent);
  }
  final HabitFacade _habitFacade;
  final SoldierFacade _soldierFacade;
  final SnackBarService _snackBarService;
  final StatAllocationProjectionService _projectionService;

  Future<void> _onEvent(
    SoldierDetailBlocEvent event,
    Emitter<SoldierDetailBlocState> emit,
  ) async {
    await event.map(
      watchSoldier: (e) => _onWatchSoldier(e, emit),
      updateSoldier: (e) => _onUpdateSoldier(e, emit),
      modifyStat: (e) => _onModifyStat(e, emit),
      applyStats: (e) => _onApplyStats(e, emit),
    );
  }

  Future<void> _onWatchSoldier(
    _WatchSoldierEvent event,
    Emitter<SoldierDetailBlocState> emit,
  ) async {
    final result = await _habitFacade.getAllHabitsUseCase(NoParams());

    switch (result) {
      case Failure():
        emit(state.copyWith(blocStatus: SoldierDetailBlocStatus.error));

      case Success(:final value):
        final soldierStream = value.map((habits) {
          return habits.where((h) => h.id == event.habitId).firstOrNull;
        });

        await emit.forEach(
          soldierStream,
          onData: (habit) {
            if (habit == null) {
              return state.copyWith(blocStatus: SoldierDetailBlocStatus.error);
            }

            if (habit.soldier == null) {
              return state.copyWith(blocStatus: SoldierDetailBlocStatus.error);
            }

            final newState = state.copyWith(
              blocStatus: SoldierDetailBlocStatus.loaded,
              soldier: habit.soldier,
              habit: habit,
            );
            return newState.copyWith(
              projection: _computeProjection(newState),
            );
          },
          onError: (error, stackTrace) {
            LoggerService.logError('Error watching soldier', error, stackTrace);
            _snackBarService.showSnackBar(
              message: 'Failed to load companion data.',
              type: SnackBarType.error,
              tryAgainCallback: () {
                if (isClosed) return;
                add(SoldierDetailBlocEvent.watchSoldier(event.habitId));
              },
            );
            return state.copyWith(blocStatus: SoldierDetailBlocStatus.error);
          },
        );
    }
  }

  Future<void> _onUpdateSoldier(
    _UpdateSoldierEvent event,
    Emitter<SoldierDetailBlocState> emit,
  ) async {
    final result = await _soldierFacade.updateSoldierUseCase(event.dto);

    switch (result) {
      case Success():
        return;

      case Failure():
        _snackBarService.showSnackBar(
          message: 'Failed to update companion. Please try again.',
          type: SnackBarType.error,
          tryAgainCallback: () {
            if (isClosed) return;
            add(SoldierDetailBlocEvent.updateSoldier(event.dto));
          },
        );
    }
  }

  Future<void> _onModifyStat(
    _ModifyStatEvent event,
    Emitter<SoldierDetailBlocState> emit,
  ) async {
    if (state.soldier == null) return;

    final delta = event.delta;

    if (delta > 0) {
      final pendingTotal =
          state.pendingArmor +
          state.pendingStrength +
          state.pendingIntelligence +
          state.pendingSpeed +
          state.pendingLuck +
          state.pendingVitality;

      final available = SoldierStatsService.calculateAvailableSkillPoints(
        state.soldier!,
        pendingTotal,
      );

      if (available <= 0) return;

      final dbValue = switch (event.statType) {
        StatType.armor => state.soldier!.armor,
        StatType.strength => state.soldier!.strength,
        StatType.intelligence => state.soldier!.intelligence,
        StatType.speed => state.soldier!.speed,
        StatType.luck => state.soldier!.luck,
        StatType.vitality => state.soldier!.vitality,
      };
      final currentPendingForStat = switch (event.statType) {
        StatType.armor => state.pendingArmor,
        StatType.strength => state.pendingStrength,
        StatType.intelligence => state.pendingIntelligence,
        StatType.speed => state.pendingSpeed,
        StatType.luck => state.pendingLuck,
        StatType.vitality => state.pendingVitality,
      };

      if (dbValue + currentPendingForStat + delta >
          SoldierStatsService.maxStatValue) {
        return;
      }
    }

    final currentPending = switch (event.statType) {
      StatType.armor => state.pendingArmor,
      StatType.strength => state.pendingStrength,
      StatType.intelligence => state.pendingIntelligence,
      StatType.speed => state.pendingSpeed,
      StatType.luck => state.pendingLuck,
      StatType.vitality => state.pendingVitality,
    };

    if (delta < 0 && currentPending <= 0) return;

    final newPending = currentPending + delta;

    final newState = switch (event.statType) {
      StatType.armor => state.copyWith(pendingArmor: newPending),
      StatType.strength => state.copyWith(pendingStrength: newPending),
      StatType.intelligence => state.copyWith(pendingIntelligence: newPending),
      StatType.speed => state.copyWith(pendingSpeed: newPending),
      StatType.luck => state.copyWith(pendingLuck: newPending),
      StatType.vitality => state.copyWith(pendingVitality: newPending),
    };
    emit(newState.copyWith(projection: _computeProjection(newState)));
  }

  Future<void> _onApplyStats(
    _ApplyStatsEvent event,
    Emitter<SoldierDetailBlocState> emit,
  ) async {
    if (state.soldier == null) return;

    final soldier = state.soldier!;
    final dto = ApplyStatsDto(
      soldierId: soldier.id,
      soldierClass: soldier.soldierClass,
      level: soldier.level,
      armor: soldier.armor + state.pendingArmor,
      strength: soldier.strength + state.pendingStrength,
      intelligence: soldier.intelligence + state.pendingIntelligence,
      speed: soldier.speed + state.pendingSpeed,
      luck: soldier.luck + state.pendingLuck,
      vitality: soldier.vitality + state.pendingVitality,
    );

    final result = await _soldierFacade.applyStatsUseCase(dto);

    switch (result) {
      case Success():
        final newState = state.copyWith(
          pendingArmor: 0,
          pendingStrength: 0,
          pendingIntelligence: 0,
          pendingSpeed: 0,
          pendingLuck: 0,
          pendingVitality: 0,
        );
        emit(newState.copyWith(projection: _computeProjection(newState)));
        _snackBarService.showSnackBar(
          message: 'Stats applied successfully.',
          type: SnackBarType.success,
        );

      case Failure():
        _snackBarService.showSnackBar(
          message: 'Failed to apply stats. Please try again.',
          type: SnackBarType.error,
          tryAgainCallback: () {
            if (isClosed) return;
            add(const SoldierDetailBlocEvent.applyStats());
          },
        );
    }
  }

  StatAllocationProjectionResult? _computeProjection(
    SoldierDetailBlocState currentState,
  ) {
    final soldier = currentState.soldier;
    if (soldier == null) {
      return null;
    }

    return _projectionService.build(
      persistedStats: IdentityAttributesContainer(
        armor: soldier.armor,
        strength: soldier.strength,
        intelligence: soldier.intelligence,
        speed: soldier.speed,
        luck: soldier.luck,
        vitality: soldier.vitality,
      ),
      pendingStats: IdentityAttributesContainer(
        armor: currentState.pendingArmor,
        strength: currentState.pendingStrength,
        intelligence: currentState.pendingIntelligence,
        speed: currentState.pendingSpeed,
        luck: currentState.pendingLuck,
        vitality: currentState.pendingVitality,
      ),
      basicAttackSkill: SkillRegistry.byClass[soldier.soldierClass]!.firstWhere(
        (skill) => skill.isBasicAttack,
      ),
      baseline: ClassCombatProfile.soldierProfiles[soldier.soldierClass]!
          .toBaseline(),
    );
  }
}
