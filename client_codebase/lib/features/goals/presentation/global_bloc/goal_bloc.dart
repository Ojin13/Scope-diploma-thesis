import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:rxdart/rxdart.dart';
import 'package:scope/app/services/modal_service.dart';
import 'package:scope/app/services/snackbar_service.dart';
import 'package:scope/app/ui/modals/reward_unlock_dialog.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/goals/domain/models/premade_goal.dart';
import 'package:scope/features/goals/domain/services/goal_facade.dart';
import 'package:scope/features/goals/domain/usecases/dto/activate_goal_linked_habit_dto.dart';
import 'package:scope/features/goals/domain/usecases/dto/add_goal_period_dto.dart';
import 'package:scope/features/goals/domain/usecases/dto/create_period_sub_goal_dto.dart';
import 'package:scope/features/goals/domain/usecases/dto/delete_goal_dto.dart';
import 'package:scope/features/goals/domain/usecases/dto/goal_completion_dto.dart';
import 'package:scope/features/goals/domain/usecases/dto/goal_creation_dto.dart';
import 'package:scope/features/goals/domain/usecases/dto/goal_settings_update_dto.dart';
import 'package:scope/features/goals/domain/usecases/dto/goal_update_dto.dart';
import 'package:scope/features/goals/domain/usecases/dto/link_task_to_goal_dto.dart';
import 'package:scope/features/goals/domain/usecases/dto/unlock_sub_goal_early_dto.dart';
import 'package:scope/features/profile/domain/services/exp_calculation_service.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_design/colors/app_colors.dart';

part 'goal_bloc.freezed.dart';
part 'goal_bloc_event.dart';
part 'goal_bloc_state.dart';

EventTransformer<_UpdateGoalEvent> _conditionalDebounceUpdateGoal(
  Duration duration,
) {
  return (events, mapper) {
    final debouncedEvents = events
        .where(_shouldDebounceUpdateGoal)
        .debounceTime(duration);

    final immediateEvents = events.where(
      (event) => !_shouldDebounceUpdateGoal(event),
    );

    return MergeStream([debouncedEvents, immediateEvents]).flatMap(mapper);
  };
}

bool _shouldDebounceUpdateGoal(_UpdateGoalEvent event) {
  final dto = event.dto;
  return dto.name != null || dto.description != null;
}

@singleton
class GoalBloc extends Bloc<GoalBlocEvent, GoalBlocState> {
  GoalBloc({
    required GoalFacade goalFacade,
    required SnackBarService snackBarService,
    required DayChangeService dayChangeService,
  }) : _goalFacade = goalFacade,
       _snackBarService = snackBarService,
       _dayChangeService = dayChangeService,
       super(const GoalBlocState()) {
    on<GoalBlocEvent>(_onEvent);
    on<_UpdateGoalEvent>(
      _onUpdateGoal,
      transformer: _conditionalDebounceUpdateGoal(
        const Duration(milliseconds: 300),
      ),
    );

    add(const GoalBlocEvent.watchGoals());
    add(const GoalBlocEvent.watchPremadeGoals());
    add(const GoalBlocEvent.autoUnlockSubGoals());
  }
  final GoalFacade _goalFacade;
  final SnackBarService _snackBarService;
  final DayChangeService _dayChangeService;

  Future<void> _onEvent(
    GoalBlocEvent event,
    Emitter<GoalBlocState> emit,
  ) async {
    await event.map(
      watchGoals: (e) => _onWatchGoals(e, emit),
      watchPremadeGoals: (e) => _onWatchPremadeGoals(e, emit),
      createGoal: (e) => _onCreateGoal(e, emit),
      updateGoal: (e) => Future<void>.value(),
      deleteGoal: (e) => _onDeleteGoal(e, emit),
      triggerGoalCompletion: (e) => _onTriggerGoalCompletion(e, emit),
      linkTaskToGoal: (e) => _onLinkTaskToGoal(e, emit),
      unlinkTaskFromGoal: (e) => _onUnlinkTaskFromGoal(e, emit),
      activateLinkedHabit: (e) => _onActivateLinkedHabit(e, emit),
      autoUnlockSubGoals: (e) => _onAutoUnlockSubGoals(e, emit),
      unlockSubGoalEarly: (e) => _onUnlockSubGoalEarly(e, emit),
      completeInfocard: (e) => _onCompleteInfocard(e, emit),
      addGoalPeriod: (e) => _onAddGoalPeriod(e, emit),
      createPeriodSubGoal: (e) => _onCreatePeriodSubGoal(e, emit),
      updateGoalSettings: (e) => _onUpdateGoalSettings(e, emit),
    );
  }

  Future<void> _onWatchGoals(
    _WatchGoalsEvent event,
    Emitter<GoalBlocState> emit,
  ) async {
    final result = await _goalFacade.getAllGoalsUsecase(NoParams());

    switch (result) {
      case Failure():
        _triggerGoalLoadSnackBarError();
        emit(state.copyWith(status: GoalBlocStatus.error));
      case Success(:final value):
        await emit.forEach(
          value,
          onData: (goals) {
            return state.copyWith(
              allGoals: goals,
              status: GoalBlocStatus.loaded,
            );
          },
          onError: (error, stackTrace) {
            LoggerService.logError('Error in goals stream', error, stackTrace);
            _triggerGoalLoadSnackBarError();
            return state.copyWith(status: GoalBlocStatus.error);
          },
        );
    }
  }

  Future<void> _onCreateGoal(
    _CreateGoalEvent event,
    Emitter<GoalBlocState> emit,
  ) async {
    final result = await _goalFacade.createGoalUsecase(event.dto);

    switch (result) {
      case Failure():
        _snackBarService.showSnackBar(
          message: 'Failed to create goal. Please try again.',
          type: SnackBarType.error,
          tryAgainCallback: () {
            if (isClosed) return;
            add(GoalBlocEvent.createGoal(event.dto));
          },
        );
      case Success():
        _snackBarService.showSnackBar(
          message: 'Goal created successfully.',
          type: SnackBarType.success,
        );
    }
  }

  Future<void> _onUpdateGoal(
    _UpdateGoalEvent event,
    Emitter<GoalBlocState> emit,
  ) async {
    final result = await _goalFacade.updateGoalUsecase(event.dto);

    switch (result) {
      case Failure():
        _snackBarService.showSnackBar(
          message: 'Failed to update goal. Please try again.',
          type: SnackBarType.error,
          tryAgainCallback: () {
            if (isClosed) return;
            add(GoalBlocEvent.updateGoal(event.dto));
          },
        );
      case Success():
        return;
    }
  }

  Future<void> _onDeleteGoal(
    _DeleteGoalEvent event,
    Emitter<GoalBlocState> emit,
  ) async {
    final result = await _goalFacade.deleteGoalUsecase(event.dto);

    switch (result) {
      case Failure():
        _snackBarService.showSnackBar(
          message: 'Failed to delete goal. Please try again.',
          type: SnackBarType.error,
          tryAgainCallback: () {
            if (isClosed) return;
            add(GoalBlocEvent.deleteGoal(event.dto));
          },
        );
      case Success():
        _snackBarService.showSnackBar(
          message: 'Goal deleted successfully.',
          type: SnackBarType.success,
        );
    }
  }

  Future<void> _onTriggerGoalCompletion(
    _TriggerGoalCompletionEvent event,
    Emitter<GoalBlocState> emit,
  ) async {
    final result = await _goalFacade.triggerGoalCompletionUsecase(event.dto);

    switch (result) {
      case Failure():
        _snackBarService.showSnackBar(
          message: 'Failed to update goal completion status. Please try again.',
          type: SnackBarType.error,
          tryAgainCallback: () {
            if (isClosed) return;
            add(GoalBlocEvent.triggerGoalCompletion(event.dto));
          },
        );
      case Success():
        final isPremadeCompletion =
            event.dto.isCompleted && event.dto.goal.premadeGoalId != null;

        if (isPremadeCompletion) {
          final reward = ExpCalculationService.goalCompletionReward(
            event.dto.goal.timePeriod.timePeriodType,
          );
          unawaited(
            ModalService.showModal<void>(
              modal: RewardUnlockDialog(
                icon: Icons.flag,
                iconColor: AppColorType.primary,
                title: 'Goal\nCompleted!',
                name: event.dto.goal.name,
                expReward: reward.exp,
                goldReward: reward.gold,
              ),
            ),
          );
        } else {
          final statusText = event.dto.isCompleted ? 'completed' : 'reopened';
          _snackBarService.showSnackBar(
            message: 'Goal $statusText successfully.',
            type: SnackBarType.success,
          );
        }
    }
  }

  void _triggerGoalLoadSnackBarError() {
    _snackBarService.showSnackBar(
      message: 'Failed to load goals.',
      type: SnackBarType.error,
      tryAgainCallback: () {
        if (isClosed) return;
        add(const GoalBlocEvent.watchGoals());
      },
    );
  }

  Future<void> _onLinkTaskToGoal(
    _LinkTaskToGoalEvent event,
    Emitter<GoalBlocState> emit,
  ) async {
    final result = await _goalFacade.addTaskToGoalUsecase(event.dto);

    switch (result) {
      case Failure():
        _snackBarService.showSnackBar(
          message: 'Failed to link task to goal. Please try again.',
          type: SnackBarType.error,
          tryAgainCallback: () {
            if (isClosed) return;
            add(GoalBlocEvent.linkTaskToGoal(event.dto));
          },
        );
      case Success():
        _snackBarService.showSnackBar(
          message: 'Task linked to goal successfully.',
          type: SnackBarType.success,
        );
    }
  }

  Future<void> _onUnlinkTaskFromGoal(
    _UnlinkTaskFromGoalEvent event,
    Emitter<GoalBlocState> emit,
  ) async {
    final result = await _goalFacade.removeTaskFromGoalUsecase(event.dto);

    switch (result) {
      case Failure():
        _snackBarService.showSnackBar(
          message: 'Failed to unlink task from goal. Please try again.',
          type: SnackBarType.error,
          tryAgainCallback: () {
            if (isClosed) return;
            add(GoalBlocEvent.unlinkTaskFromGoal(event.dto));
          },
        );
      case Success():
        _snackBarService.showSnackBar(
          message: 'Task unlinked from goal successfully.',
          type: SnackBarType.success,
        );
    }
  }

  Future<void> _onWatchPremadeGoals(
    _WatchPremadeGoalsEvent event,
    Emitter<GoalBlocState> emit,
  ) async {
    final result = await _goalFacade.getPremadeGoalsUseCase(NoParams());

    switch (result) {
      case Failure():
        break;
      case Success(:final value):
        await emit.forEach(
          value,
          onData: (premadeGoals) {
            return state.copyWith(premadeGoals: premadeGoals);
          },
          onError: (error, stackTrace) {
            LoggerService.logError(
              'Error in premade goals stream',
              error,
              stackTrace,
            );
            return state;
          },
        );
    }
  }

  Future<void> _onActivateLinkedHabit(
    _ActivateLinkedHabitEvent event,
    Emitter<GoalBlocState> emit,
  ) async {
    final result = await _goalFacade.activateGoalLinkedHabitUsecase(event.dto);

    switch (result) {
      case Failure():
        _snackBarService.showSnackBar(
          message: 'Failed to activate habit. Please try again.',
          type: SnackBarType.error,
          tryAgainCallback: () {
            if (isClosed) return;
            add(GoalBlocEvent.activateLinkedHabit(event.dto));
          },
        );
      case Success():
        _snackBarService.showSnackBar(
          message: 'Habit activated successfully.',
          type: SnackBarType.success,
        );
    }
  }

  // runs on startup (BehaviorSubject emits immediately) and on day change.
  // goals watch stream picks up any newly created sub-goals on its own.
  Future<void> _onAutoUnlockSubGoals(
    _AutoUnlockSubGoalsEvent event,
    Emitter<GoalBlocState> emit,
  ) async {
    await emit.forEach(
      _dayChangeService.dayChangeStream.asyncMap((_) async {
        return _goalFacade.autoUnlockSubGoalsUsecase(NoParams());
      }),
      onData: (Result<void> result) {
        return state;
      },
      onError: (error, stackTrace) {
        LoggerService.logError(
          'Error in auto-unlock stream',
          error,
          stackTrace,
        );
        return state;
      },
    );
  }

  Future<void> _onUnlockSubGoalEarly(
    _UnlockSubGoalEarlyEvent event,
    Emitter<GoalBlocState> emit,
  ) async {
    final result = await _goalFacade.unlockSubGoalEarlyUseCase(event.dto);

    switch (result) {
      case Failure():
        _snackBarService.showSnackBar(
          message: 'Failed to unlock. Please try again.',
          type: SnackBarType.error,
          tryAgainCallback: () {
            if (isClosed) return;
            add(GoalBlocEvent.unlockSubGoalEarly(event.dto));
          },
        );
      case Success():
        _snackBarService.showSnackBar(
          message: 'Sub-goal unlocked for ${event.dto.goldCost} gold.',
          type: SnackBarType.success,
        );
    }
  }

  Future<void> _onCompleteInfocard(
    _CompleteInfocardEvent event,
    Emitter<GoalBlocState> emit,
  ) async {
    final result = await _goalFacade.completeInfocardUsecase(event.infocardId);

    switch (result) {
      case Failure():
        _snackBarService.showSnackBar(
          message: 'Failed to mark infocard as read. Please try again.',
          type: SnackBarType.error,
          tryAgainCallback: () {
            if (isClosed) return;
            add(GoalBlocEvent.completeInfocard(event.infocardId));
          },
        );
      case Success(:final value):
        _snackBarService.showSnackBar(
          message: 'Infocard marked as read.',
          type: SnackBarType.success,
        );

        if (value != null) {
          await _tryAutoCompleteGoal(value);
        }
    }
  }

  Future<void> _onAddGoalPeriod(
    _AddGoalPeriodEvent event,
    Emitter<GoalBlocState> emit,
  ) async {
    final result = await _goalFacade.addGoalPeriodUsecase(event.dto);

    switch (result) {
      case Failure():
        _snackBarService.showSnackBar(
          message: 'Failed to add period. Please try again.',
          type: SnackBarType.error,
          tryAgainCallback: () {
            if (isClosed) return;
            add(GoalBlocEvent.addGoalPeriod(event.dto));
          },
        );
      case Success():
        _snackBarService.showSnackBar(
          message: 'New period added successfully.',
          type: SnackBarType.success,
        );
    }
  }

  Future<void> _onCreatePeriodSubGoal(
    _CreatePeriodSubGoalEvent event,
    Emitter<GoalBlocState> emit,
  ) async {
    final result = await _goalFacade.createPeriodSubGoalUsecase(event.dto);

    switch (result) {
      case Failure():
        _snackBarService.showSnackBar(
          message: 'Failed to create sub-goal. Please try again.',
          type: SnackBarType.error,
          tryAgainCallback: () {
            if (isClosed) return;
            add(GoalBlocEvent.createPeriodSubGoal(event.dto));
          },
        );
      case Success():
        break;
    }
  }

  Future<void> _onUpdateGoalSettings(
    _UpdateGoalSettingsEvent event,
    Emitter<GoalBlocState> emit,
  ) async {
    final result = await _goalFacade.updateGoalSettingsUsecase(event.dto);

    switch (result) {
      case Failure():
        _snackBarService.showSnackBar(
          message: 'Failed to update settings. Please try again.',
          type: SnackBarType.error,
          tryAgainCallback: () {
            if (isClosed) return;
            add(GoalBlocEvent.updateGoalSettings(event.dto));
          },
        );
      case Success():
        _snackBarService.showSnackBar(
          message: 'Goal settings updated.',
          type: SnackBarType.success,
        );
    }
  }

  Future<void> _tryAutoCompleteGoal(String goalId) async {
    final checkResult = await _goalFacade.checkLeafGoalAutoCompletionUsecase(
      goalId,
    );

    if (checkResult is Failure) return;

    final goalToComplete = checkResult.getValue();
    if (goalToComplete == null) return;

    final dto = GoalCompletionDto(goal: goalToComplete, isCompleted: true);
    final result = await _goalFacade.triggerGoalCompletionUsecase(dto);

    if (result is Success && goalToComplete.premadeGoalId != null) {
      final reward = ExpCalculationService.goalCompletionReward(
        goalToComplete.timePeriod.timePeriodType,
      );
      unawaited(
        ModalService.showModal<void>(
          modal: RewardUnlockDialog(
            icon: Icons.flag,
            iconColor: AppColorType.primary,
            title: 'Goal\nCompleted!',
            name: goalToComplete.name,
            expReward: reward.exp,
            goldReward: reward.gold,
          ),
        ),
      );
    }
  }
}
