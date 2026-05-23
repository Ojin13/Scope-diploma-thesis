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
import 'package:scope/features/goals/domain/services/goal_facade.dart';
import 'package:scope/features/goals/domain/usecases/dto/goal_completion_dto.dart';
import 'package:scope/features/journal/domain/models/journal_entry.dart';
import 'package:scope/features/journal/domain/services/journal_entry_facade.dart';
import 'package:scope/features/profile/domain/services/exp_calculation_service.dart';
import 'package:scope/features/tasks/domain/models/task.dart';
import 'package:scope/features/tasks/domain/services/task_facade.dart';
import 'package:scope/features/tasks/domain/usecases/dto/change_parent_task_dto.dart';
import 'package:scope/features/tasks/domain/usecases/dto/change_task_deadline_dto.dart';
import 'package:scope/features/tasks/domain/usecases/dto/delete_task_dto.dart';
import 'package:scope/features/tasks/domain/usecases/dto/task_completion_dto.dart';
import 'package:scope/features/tasks/domain/usecases/dto/task_creation_dto.dart';
import 'package:scope/features/tasks/domain/usecases/dto/task_modification_dto.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/mockable_date.dart';
import 'package:scope_design/scope_design.dart';

part 'tasks_bloc.freezed.dart';
part 'tasks_bloc_event.dart';
part 'tasks_bloc_state.dart';

// Conditional transformer that applies debouncing only for certain event properties
EventTransformer<_UpdateTaskEvent> _conditionalDebounceUpdateTask(
  Duration duration,
) {
  return (events, mapper) {
    // Split events into two streams based on whether they should be debounced
    final debouncedEvents = events
        .where(_shouldDebounceUpdateTask)
        .debounceTime(duration);

    final immediateEvents = events.where(
      (event) => !_shouldDebounceUpdateTask(event),
    );

    // Merge the two streams and apply the mapper
    return MergeStream([debouncedEvents, immediateEvents]).flatMap(mapper);
  };
}

bool _shouldDebounceUpdateTask(_UpdateTaskEvent event) {
  final dto = event.dto;
  // Debounce if only text fields (name or description) are being updated
  // For other updates, process immediately to reflect UI changes without delay
  return dto.name != null || dto.description != null;
}

@singleton
class TasksBloc extends Bloc<TasksBlocEvent, TasksBlocState> {
  TasksBloc({
    required TaskFacade taskFacade,
    required GoalFacade goalFacade,
    required JournalEntryFacade journalEntryFacade,
    required SnackBarService snackBarService,
  }) : _taskFacade = taskFacade,
       _goalFacade = goalFacade,
       _journalEntryFacade = journalEntryFacade,
       _snackBarService = snackBarService,
       super(
         TasksBlocState(selectedDate: MockableDate.localNow().getStartOfDay()),
       ) {
    on<TasksBlocEvent>(_onEvent);
    on<_UpdateTaskEvent>(
      _onUpdateTask,
      transformer: _conditionalDebounceUpdateTask(
        const Duration(milliseconds: 300),
      ),
    );

    // Automatically initialize when the bloc is created
    add(const TasksBlocEvent.watchTasks());
    add(const TasksBlocEvent.watchTasksInTimePeriods());
    add(const TasksBlocEvent.watchJournalEntries());
    add(const TasksBlocEvent.watchGoals());
  }
  final TaskFacade _taskFacade;
  final GoalFacade _goalFacade;
  final JournalEntryFacade _journalEntryFacade;
  final SnackBarService _snackBarService;

  Future<void> _onEvent(
    TasksBlocEvent event,
    Emitter<TasksBlocState> emit,
  ) async {
    await event.map(
      watchTasks: (e) => _onWatchTasks(e, emit),
      watchTasksInTimePeriods: (e) => _onWatchTasksInTimePeriods(e, emit),
      watchJournalEntries: (e) => _onWatchJournalEntries(e, emit),
      watchGoals: (e) => _onWatchGoals(e, emit),
      triggerTaskCompletion: (e) => _onTaskCompletionTriggered(e, emit),
      createTask: (e) => _onCreateTask(e, emit),
      updateTask: (e) =>
          Future<void>.value(), // Handled by dedicated handler with debounce
      selectDate: (e) => _onSelectDate(e, emit),
      deleteTask: (e) => _onDeleteTask(e, emit),
      changeTaskDeadline: (e) => _onChangeTaskDeadline(e, emit),
      changeParentTask: (e) => _onChangeParentTask(e, emit),
      undoTaskDeletion: (e) => _onUndoTaskDeletion(e, emit),
      switchTimePeriodWithSync: (e) => _onSwitchTimePeriodWithSync(e, emit),
    );
  }

  Future<void> _onDeleteTask(
    _DeleteTaskEvent event,
    Emitter<TasksBlocState> emit,
  ) async {
    final deletionResult = await _taskFacade.deleteTaskUsecase(event.dto);

    switch (deletionResult) {
      case Failure():
        _snackBarService.showSnackBar(
          message: 'Failed to delete task.',
          type: SnackBarType.error,
          tryAgainCallback: () {
            if (isClosed) return;
            add(TasksBlocEvent.deleteTask(event.dto));
          },
        );
      case Success():
        _snackBarService.showSnackBar(
          message: 'Task deleted successfully.',
          type: SnackBarType.success,
          undoCallback: () {
            if (isClosed) return;
            add(TasksBlocEvent.undoTaskDeletion(event.dto.task));
          },
        );
    }
  }

  Future<void> _onUpdateTask(
    _UpdateTaskEvent event,
    Emitter<TasksBlocState> emit,
  ) async {
    final updateResult = await _taskFacade.updateTaskUsecase(event.dto);

    switch (updateResult) {
      case Failure():
        _snackBarService.showSnackBar(
          message: 'Failed to update task.',
          type: SnackBarType.error,
          tryAgainCallback: () {
            if (isClosed) return;
            add(TasksBlocEvent.updateTask(event.dto));
          },
        );
      case Success():
        return;
    }
  }

  Future<void> _onCreateTask(
    _CreateTaskEvent event,
    Emitter<TasksBlocState> emit,
  ) async {
    final creationResult = await _taskFacade.createTaskUsecase(event.dto);

    switch (creationResult) {
      case Failure():
        _snackBarService.showSnackBar(
          message: 'Failed to create task.',
          type: SnackBarType.error,
          tryAgainCallback: () {
            if (isClosed) return;
            add(TasksBlocEvent.createTask(event.dto));
          },
        );
      case Success():
        return;
    }
  }

  Future<void> _onTaskCompletionTriggered(
    _TriggerTaskCompletionEvent event,
    Emitter<TasksBlocState> emit,
  ) async {
    final triggeredCompletionResult = await _taskFacade.completeTaskUseCase(
      event.dto,
    );

    switch (triggeredCompletionResult) {
      case Failure():
        _snackBarService.showSnackBar(
          message: 'Failed to update task completion status.',
          type: SnackBarType.error,
          tryAgainCallback: () {
            if (isClosed) return;
            add(TasksBlocEvent.triggerTaskCompletion(event.dto));
          },
        );
      case Success():
        // Check if the parent goal should be auto-completed
        final linkedGoalId = event.dto.originalTask.linkedGoal?.id;
        if (event.dto.isCompleted && linkedGoalId != null) {
          await _tryAutoCompleteGoal(linkedGoalId);
        }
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

  Future<void> _onWatchTasksInTimePeriods(
    _WatchTasksInTimePeriodsEvent event,
    Emitter<TasksBlocState> emit,
  ) async {
    final tasksInTimeStream = await _taskFacade.getTasksInTimePeriodUsecase(
      NoParams(),
    );

    if (tasksInTimeStream is Failure) {
      _triggerTaskLoadSnackBarError();
      emit(state.copyWith(blocStatus: TasksBlocStatus.error));
      return;
    }

    await emit.forEach(
      tasksInTimeStream.getValue()!,
      onData: (tasksInTime) {
        return state.copyWith(
          tasksForTimePeriod: tasksInTime,
          blocStatus: TasksBlocStatus.loaded,
        );
      },
      onError: (e, stackTrace) {
        _triggerTaskLoadSnackBarError();
        LoggerService.logError(
          'Error in tasks in time periods stream',
          e,
          stackTrace,
        );
        return state.copyWith(blocStatus: TasksBlocStatus.error);
      },
    );
  }

  Future<void> _onWatchJournalEntries(
    _WatchJournalEntriesEvent event,
    Emitter<TasksBlocState> emit,
  ) async {
    final journalStream = await _journalEntryFacade.getAllJournalEntriesUsecase(
      NoParams(),
    );

    if (journalStream is Failure) {
      return;
    }

    await emit.forEach(
      journalStream.getValue()!,
      onData: (entries) => state.copyWith(journalEntries: entries),
      onError: (e, stackTrace) {
        LoggerService.logError(
          'Error in journal entries stream',
          e,
          stackTrace,
        );
        return state;
      },
    );
  }

  Future<void> _onWatchGoals(
    _WatchGoalsEvent event,
    Emitter<TasksBlocState> emit,
  ) async {
    final goalsStream = await _goalFacade.getAllGoalsUsecase(NoParams());

    if (goalsStream is Failure) {
      return;
    }

    await emit.forEach(
      goalsStream.getValue()!,
      onData: (goals) => state.copyWith(allGoals: goals),
      onError: (e, stackTrace) {
        LoggerService.logError('Error in goals stream', e, stackTrace);
        return state;
      },
    );
  }

  Future<void> _onWatchTasks(
    _WatchTasksEvent event,
    Emitter<TasksBlocState> emit,
  ) async {
    final hydratedTaskStream = await _taskFacade.getAllTasksUsecase(
      NoParams(),
    );

    if (hydratedTaskStream is Failure) {
      _triggerTaskLoadSnackBarError();
      emit(state.copyWith(blocStatus: TasksBlocStatus.error));
      return;
    }

    await emit.forEach(
      hydratedTaskStream.getValue()!,
      onData: (tasks) {
        return state.copyWith(
          allTasks: tasks,
          blocStatus: TasksBlocStatus.loaded,
        );
      },
      onError: (_, _) {
        _triggerTaskLoadSnackBarError();
        LoggerService.logError('Error in all tasks stream');
        return state.copyWith(blocStatus: TasksBlocStatus.error);
      },
    );
  }

  void _triggerTaskLoadSnackBarError() {
    _snackBarService.showSnackBar(
      message: 'Failed to load tasks.',
      type: SnackBarType.error,
      tryAgainCallback: () {
        if (isClosed) return;
        add(const TasksBlocEvent.watchTasks());
      },
    );
  }

  Future<void> _onSelectDate(
    _SelectDateEvent event,
    Emitter<TasksBlocState> emit,
  ) async {
    emit(state.copyWith(selectedDate: event.date));
  }

  Future<void> _onChangeTaskDeadline(
    _ChangeTaskDeadlineEvent event,
    Emitter<TasksBlocState> emit,
  ) async {
    final result = await _taskFacade.changeTaskDeadlineUsecase(event.dto);

    switch (result) {
      case Failure():
        _snackBarService.showSnackBar(
          message: 'Failed to change deadline.',
          type: SnackBarType.error,
          tryAgainCallback: () {
            if (isClosed) return;
            add(TasksBlocEvent.changeTaskDeadline(event.dto));
          },
        );
      case Success():
        _snackBarService.showSnackBar(
          message: 'Deadline updated successfully.',
          type: SnackBarType.success,
        );
    }
  }

  Future<void> _onChangeParentTask(
    _ChangeParentTaskEvent event,
    Emitter<TasksBlocState> emit,
  ) async {
    final result = await _taskFacade.changeParentTaskUsecase(event.dto);

    switch (result) {
      case Failure():
        _snackBarService.showSnackBar(
          message: 'Failed to change parent task.',
          type: SnackBarType.error,
          tryAgainCallback: () {
            if (isClosed) return;
            add(TasksBlocEvent.changeParentTask(event.dto));
          },
        );
      case Success():
        _snackBarService.showSnackBar(
          message: 'Parent task updated successfully.',
          type: SnackBarType.success,
        );
    }
  }

  Future<void> _onUndoTaskDeletion(
    _UndoTaskDeletionEvent event,
    Emitter<TasksBlocState> emit,
  ) async {
    final result = await _taskFacade.undoTaskDeletionUsecase(event.task);

    switch (result) {
      case Failure():
        _snackBarService.showSnackBar(
          message: 'Failed to restore task.',
          type: SnackBarType.error,
          tryAgainCallback: () {
            if (isClosed) return;
            add(TasksBlocEvent.undoTaskDeletion(event.task));
          },
        );
      case Success():
        _snackBarService.showSnackBar(
          message: 'Task restored successfully.',
          type: SnackBarType.success,
        );
    }
  }

  Future<void> _onSwitchTimePeriodWithSync(
    _SwitchTimePeriodWithSyncEvent event,
    Emitter<TasksBlocState> emit,
  ) async {
    final currentDate = state.selectedDate;

    // Store the current date for the period we're leaving
    final updatedLastViewedDates = Map<TimePeriodType, DateTime>.from(
      state.lastViewedDates,
    );
    updatedLastViewedDates[event.previousPeriodType] = currentDate;

    final newDate = _calculateSyncedDate(
      currentDate,
      event.previousPeriodType,
      event.newPeriodType,
      updatedLastViewedDates,
    );

    emit(
      state.copyWith(
        selectedTimePeriod: event.newPeriodType,
        selectedDate: newDate,
        lastViewedDates: updatedLastViewedDates,
      ),
    );
  }

  DateTime _calculateSyncedDate(
    DateTime currentDate,
    TimePeriodType fromType,
    TimePeriodType toType,
    Map<TimePeriodType, DateTime> lastViewedDates,
  ) {
    // Moving to larger period - use the containing period's start date.
    // When coming from a week, anchor on the Thursday (ISO majority rule) so
    // a week that straddles two months/years is attributed to the period that
    // owns most of its days, matching user perception.
    if (toType.isLargerThan(fromType)) {
      final anchor = fromType == TimePeriodType.week
          ? currentDate.add(const Duration(days: 3))
          : currentDate;
      return anchor.getStartOfTimePeriod(toType);
    }

    // Moving to smaller period - try to restore previous position if compatible
    final lastViewed = lastViewedDates[toType];
    if (lastViewed != null &&
        lastViewed.isInSamePeriodAs(currentDate, fromType)) {
      // The last viewed date for the target period is within the current
      // larger period, so restore it
      return lastViewed;
    }

    // No compatible previous position - use the first item of the current period
    return switch (toType) {
      TimePeriodType.day => currentDate.getStartOfTimePeriod(fromType),
      TimePeriodType.week => currentDate.getFirstWeekOfPeriod(fromType),
      TimePeriodType.month => currentDate.getFirstMonthOfPeriod(fromType),
      TimePeriodType.year => currentDate.getStartOfYear(),
    };
  }
}
