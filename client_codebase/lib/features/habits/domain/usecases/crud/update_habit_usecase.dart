import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:scope/features/habits/domain/models/habit_interval.dart';
import 'package:scope/features/habits/domain/models/habit_unit.dart';
import 'package:scope/features/habits/domain/repository/habit_completion_log_repository.dart';
import 'package:scope/features/habits/domain/repository/habit_interval_repository.dart';
import 'package:scope/features/habits/domain/repository/habit_repository.dart';
import 'package:scope/features/habits/domain/repository/habit_unit_repository.dart';
import 'package:scope/features/habits/domain/services/habit_icon_service.dart';
import 'package:scope/features/habits/domain/usecases/dto/habit_modification_dto.dart';
import 'package:scope/features/habits/domain/usecases/dto/sealed_unit_type.dart';
import 'package:scope/features/habits/domain/usecases/notification/reconcile_habit_notifications_usecase.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_intervals_table.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_units_table.dart';
import 'package:scope_core/layers/domain/unit_of_work.dart';
import 'package:scope_core/layers/domain/usecases/base_usecase.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/mockable_date.dart';
import 'package:scope_core/utils/result.dart';
import 'package:scope_core/utils/uuid_util.dart';

@injectable
class UpdateHabitUseCase implements UseCase<void, HabitModificationDto> {
  UpdateHabitUseCase(
    this.habitRepository,
    this.habitUnitRepository,
    this.habitIntervalRepository,
    this.habitCompletionLogRepository,
    this._unitOfWork,
    this._reconcileHabitNotificationsUseCase,
  );
  HabitRepository habitRepository;
  HabitUnitRepository habitUnitRepository;
  HabitIntervalRepository habitIntervalRepository;
  HabitCompletionLogRepository habitCompletionLogRepository;
  final UnitOfWork _unitOfWork;
  final ReconcileHabitNotificationsUseCase _reconcileHabitNotificationsUseCase;

  @override
  Future<Result<void>> call(HabitModificationDto dto) async {
    LoggerService.logDebug(
      'UpdateHabitUseCase: updating habit=${dto.originalHabit.id} '
      'fromNowOn=${dto.fromNowOn} clearReminder=${dto.clearReminder} '
      'goalIntervalChanged=${dto.goalIntervalType != null} '
      'showIntervalChanged=${dto.showHabitIntervalType != null} '
      'completionGoalChanged=${dto.completionGoal != null} '
      'habitUnitChanged=${dto.habitUnitChoice != null} '
      'goalUnitChanged=${dto.goalUnitChoice != null} '
      'reminderChanged=${dto.reminderMinuteOfDay != null}',
    );
    try {
      final result = await _unitOfWork.transaction(() async {
        // 1.) Check if edit requires updating HabitIntervals
        var updateIntervals = false;
        if (dto.showHabitIntervalType != null ||
            dto.showHabitOnDays != null ||
            dto.goalIntervalType != null ||
            dto.habitUnitChoice != null ||
            dto.goalUnitChoice != null ||
            dto.completionGoal != null) {
          updateIntervals = true;
        }

        // 2.) Handle update of habit unit
        final updatedUnit = await _handleUnitUpdate(dto.habitUnitChoice);
        final updatedGoalUnit = await _handleUnitUpdate(
          dto.goalUnitChoice,
        );

        // 3.) Handle update of habit intervals if needed
        List<HabitInterval>? updatedIntervals;
        if (updateIntervals) {
          updatedIntervals = await _handleIntervalUpdate(
            dto: dto,
            updatedUnit: updatedUnit,
            updatedGoalUnit: updatedGoalUnit,
          );
        }

        // Determine the new reminderMinuteOfDay value
        final int? newReminderMinuteOfDay;
        if (dto.clearReminder) {
          newReminderMinuteOfDay = null;
        } else if (dto.reminderMinuteOfDay != null) {
          newReminderMinuteOfDay = dto.reminderMinuteOfDay;
        } else {
          newReminderMinuteOfDay = dto.originalHabit.reminderMinuteOfDay;
        }

        final updatedHabit = dto.originalHabit.copyWith(
          name: dto.name ?? dto.originalHabit.name,
          description: dto.description ?? dto.originalHabit.description,
          isBadHabit:
              dto.originalHabit.isBadHabit, // Cannot be modified after creation
          habitUnit: updatedUnit ?? dto.originalHabit.habitUnit,
          habitIntervals: updatedIntervals ?? dto.originalHabit.habitIntervals,
          habitIcon: dto.iconCode != null
              ? HabitIconService.getIconByCode(dto.iconCode!)
              : dto.originalHabit.habitIcon,
          // endDate semantics (matches `clearReminder` convention):
          //   - `clearEndDate: true` → un-retire the habit.
          //   - DTO carries `endDate: X` → set endDate to X.
          //   - DTO omits endDate (null) with `clearEndDate: false` →
          //     preserve the existing endDate. Previously this silently
          //     cleared endDate, un-retiring the habit on any unrelated
          //     update.
          endDate: dto.clearEndDate
              ? null
              : (dto.endDate ?? dto.originalHabit.endDate),
          statStrength: dto.statStrength ?? dto.originalHabit.statStrength,
          statIntelligence:
              dto.statIntelligence ?? dto.originalHabit.statIntelligence,
          statSocial: dto.statSocial ?? dto.originalHabit.statSocial,
          statVitality: dto.statVitality ?? dto.originalHabit.statVitality,
          statClarity: dto.statClarity ?? dto.originalHabit.statClarity,
          statCharisma: dto.statCharisma ?? dto.originalHabit.statCharisma,
          statWillpower: dto.statWillpower ?? dto.originalHabit.statWillpower,
          reminderMinuteOfDay: newReminderMinuteOfDay,
        );

        final habitUpdateResult = await habitRepository.update(updatedHabit);
        if (habitUpdateResult is Failure) {
          // Trigger a rollback by throwing an exception
          throw Exception('Failed to update habit');
        }

        return habitUpdateResult;
      });

      // Reconcile per-habit notifications after successful transaction
      if (result is Success) {
        unawaited(_reconcileHabitNotificationsUseCase());
      }

      return result;
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to update habit';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  Future<HabitUnit?> _handleUnitUpdate(HabitUnitChoice? habitUnitChoice) async {
    switch (habitUnitChoice) {
      case ExistingHabitUnit(:final unit):
        return unit;
      case CustomHabitUnit(:final name):
        final newUnitResult = await habitUnitRepository.create(
          HabitUnit(
            id: createUuid(),
            name: name,
            unitType: UnitType.custom,
            isDeleted: false,
          ),
        );

        switch (newUnitResult) {
          case Success(:final value):
            return value;
          case Failure():
            // Trigger a rollback by throwing an exception
            throw Exception('Failed to create habit unit');
        }
      default:
        return null;
    }
  }

  Future<List<HabitInterval>> _handleIntervalUpdate({
    required HabitModificationDto dto,
    HabitUnit? updatedUnit,
    HabitUnit? updatedGoalUnit,
  }) async {
    // Determine if we need to create a new interval or update the current one.
    // We update the current one if the interval was created the same day as we are updating it
    var onlySimpleUpdate = false;

    final currentInterval = dto.originalHabit.getCurrentInterval();
    if (currentInterval == null) {
      // Trigger a rollback by throwing an exception
      throw Exception('No active interval to update');
    }

    if (currentInterval.createdAt.isSameDay(MockableDate.localNow())) {
      onlySimpleUpdate = true;
    }

    if (onlySimpleUpdate) {
      // flow A: same-day quick update
      LoggerService.logDebug(
        'Habit was created today, quick update of current interval',
      );
      return _updateCurrentInterval(dto, updatedUnit, updatedGoalUnit);
    }

    // If user is updating completion goal/goal unit and not the goal interval, for habit with weekly or monthly interval,
    // we need to ask him if he wants to apply this change from now on, or from the start of the current week/month.
    //
    // Example 1:
    // E.g: Monday_Create:weekly -> Wednesday->Update:completionsNeeded from 5 to 10
    //      Option 1 (apply from now on):
    //        - The current interval (5) will end on Sunday, but it will still be shown on Mo, Tu and previous.
    //        - The new interval (10) will start on Monday, but it will be shown starting from Wednesday.
    //      Option 2 (just update current):
    //        - The current interval (5) will end on last day of the previous week.
    //          (If the current interval was not yet active on the last day of the previous week, it be just updated to 10)
    //        - The new interval (10) will start on Monday of the current week, and will be shown starting from Monday.
    //
    // Example 2:
    // E.g: 1_January_Create:monthly -> 15_January->Update:completionsNeeded from 5 to 10
    //      Option 1 (apply from now on):
    //        - The current interval (5) will end on 31. January, but it will still be shown from 1. to 14. January.
    //        - The new interval (10) will start on 1. January, but it will be shown starting from 15. January.
    //      Option 2 (just update current):
    //        - The current interval (5) will end on last day of the previous month.
    //          (If the current interval was not yet active on the last day of the previous month, it be just updated to 10)
    //        - The new interval (10) will start on 1. January of the current month, and will be shown starting from 1. January.

    final updatingGoalNotInterval =
        (dto.goalUnitChoice != null || dto.completionGoal != null) &&
        dto.goalIntervalType == null;
    final isWeeklyOrMonthly =
        currentInterval.goalIntervalType == GoalIntervalType.perWeek ||
        currentInterval.goalIntervalType == GoalIntervalType.perMonth;

    var createAtStartOfInterval = false;

    // TODO(dev): Test this also for months
    if (updatingGoalNotInterval && isWeeklyOrMonthly && !dto.fromNowOn) {
      // flow B: from start of the current interval

      LoggerService.logDebug('Starting special update flow');

      final lastDayOfPreviousInterval =
          currentInterval.goalIntervalType == GoalIntervalType.perWeek
          ? MockableDate.localNow().getStartOfWeek().previousDay().getEndOfDay()
          : MockableDate.localNow()
                .getStartOfMonth()
                .previousDay()
                .getEndOfDay();

      final wasActiveOnLastDayOfPreviousInterval = currentInterval.startDate
          .isBefore(lastDayOfPreviousInterval);

      // End the current active interval at the end of the previous week/month
      if (wasActiveOnLastDayOfPreviousInterval) {
        LoggerService.logDebug(
          'Current interval WAS active on the last day of the previous interval, ending it there',
        );
        await _endCurrentInterval(
          dto,
          customEndDate: lastDayOfPreviousInterval,
        );

        // Since we are artificially creating the new interval at the start
        // of the current week/month, we need to set the creation date to
        // the start of the current week/month, not today - so the filter
        // in `habit_service.getHabitsForDay()` treats the new interval as
        // visible across the whole current period (earlier days already
        // passed this week/month count toward the new goal).
        createAtStartOfInterval = true;
      } else {
        // If current interval did not exist on the last day of the previous
        // interval, just update the current interval instead
        LoggerService.logDebug(
          'Current interval was NOT active on the last day of the previous interval, just updating current interval',
        );
        return _updateCurrentInterval(dto, updatedUnit, updatedGoalUnit);
      }
    } else {
      // flow C: from now on
      LoggerService.logDebug(
        'Starting classical update flow, ending current interval',
      );
      await _endCurrentInterval(dto);
    }

    LoggerService.logDebug('Creating new interval');
    return _handleIntervalCreation(
      dto: dto,
      updatedUnit: updatedUnit,
      updatedGoalUnit: updatedGoalUnit,
      customCreationDate: createAtStartOfInterval
          ? (currentInterval.goalIntervalType == GoalIntervalType.perWeek
                ? MockableDate.localNow().getStartOfWeek()
                : MockableDate.localNow().getStartOfMonth())
          : null,
    );
  }

  // Handle cases where: Monday_Create:weekly -> Wednesday->Update:daily -> Wednesday->Update:weekly
  // In this case we would have 2 very same weekly intervals. On update, we need to check if there is already
  // any ended interval, right before the current one, that matches the new interval we are creating.
  Future<List<HabitInterval>?> _handleUpdateByMerge({
    required List<HabitInterval> intervals,
    required HabitInterval updatedInterval,
  }) async {
    // We need at least 2 intervals to be able to merge
    if (intervals.length < 2) {
      LoggerService.logDebug('Not enough intervals to merge');
      return null;
    }
    // Check if there is any ended interval, right before the current one, that matches the latest interval we are updating.
    // If so, we need to reactivate the previous interval and delete the current one as they are identical.

    // Sort intervals from newest to oldest
    final sortedIntervals = intervals.toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));

    // Compare the updated latest interval with the one before it
    final previousInterval = sortedIntervals[1];
    if (previousInterval.goalIntervalType == updatedInterval.goalIntervalType &&
        previousInterval.habitUnitId == updatedInterval.habitUnitId &&
        previousInterval.completionGoal == updatedInterval.completionGoal &&
        previousInterval.goalUnitId == updatedInterval.goalUnitId) {
      LoggerService.logDebug('Duplicate interval found, merging intervals');

      // 1.) Reactivate the previous interval
      final intervalUpdateResult = await habitIntervalRepository.update(
        previousInterval.copyWith(
          endDate: null,
          showHabitIntervalType: updatedInterval.showHabitIntervalType,
          showHabitOnDays: updatedInterval.showHabitOnDays,
        ),
      );

      if (intervalUpdateResult is Failure) {
        // Trigger a rollback by throwing an exception
        throw Exception('Failed to reactivate previous habit interval');
      }

      // 2.) Reassign any completion logs from the deleted interval to the
      // surviving one so they don't become orphaned with a dangling intervalId.
      final reassignResult = await habitCompletionLogRepository
          .reassignInterval(
            fromIntervalId: updatedInterval.id,
            toIntervalId: previousInterval.id,
          );
      if (reassignResult is Failure) {
        throw Exception('Failed to reassign completion logs during merge');
      }

      // 3.) Delete the current interval
      final deleteResult = await habitIntervalRepository.delete(
        updatedInterval.id,
      );

      if (deleteResult is Failure) {
        // Trigger a rollback by throwing an exception
        throw Exception('Failed to delete current habit interval');
      }

      // 4.) Return the updated list of intervals
      return [
        ...intervals.where((interval) => interval.id != updatedInterval.id),
        intervalUpdateResult.getValue()!,
      ];
    }

    return null;
  }

  Future<List<HabitInterval>> _updateCurrentInterval(
    HabitModificationDto dto,
    HabitUnit? updatedUnit,
    HabitUnit? updatedGoalUnit,
  ) async {
    final currentInterval = dto.originalHabit.getCurrentInterval();
    if (currentInterval == null) {
      // Trigger a rollback by throwing an exception
      throw Exception('No active interval to update');
    }

    final updatedInterval = _constructNewInterval(
      dto: dto,
      currentInterval: currentInterval,
      createNew: false,
      updatedUnit: updatedUnit,
      updatedGoalUnit: updatedGoalUnit,
    );

    // Check if update can be resolved by merging with previous interval
    final mergedIntervals = await _handleUpdateByMerge(
      intervals: dto.originalHabit.habitIntervals,
      updatedInterval: updatedInterval,
    );

    if (mergedIntervals != null) {
      return mergedIntervals;
    } else {
      LoggerService.logDebug('No merge possible, updating current interval');
    }

    final result = await habitIntervalRepository.update(updatedInterval);

    switch (result) {
      case Failure():
        // Trigger a rollback by throwing an exception
        throw Exception('Failed to update habit interval');
      case Success():
        return [
          ...dto.originalHabit.habitIntervals.where(
            (interval) => interval.id != currentInterval.id,
          ),
          updatedInterval,
        ];
    }
  }

  HabitInterval _constructNewInterval({
    required HabitModificationDto dto,
    required HabitInterval currentInterval,
    required bool createNew,
    HabitUnit? updatedUnit,
    HabitUnit? updatedGoalUnit,
    DateTime? customCreationDate,
  }) {
    final newInterval = HabitInterval(
      id: createUuid(),
      habitId: currentInterval.habitId,
      startDate: currentInterval.calculateStartDate(
        customIntervalType:
            dto.goalIntervalType ?? currentInterval.goalIntervalType,
      ),
      completionGoal: dto.completionGoal ?? currentInterval.completionGoal,
      goalUnitId: updatedGoalUnit?.id ?? currentInterval.goalUnitId,
      habitUnitId: updatedUnit?.id ?? currentInterval.habitUnitId,
      goalIntervalType:
          dto.goalIntervalType ?? currentInterval.goalIntervalType,
      showHabitIntervalType:
          dto.showHabitIntervalType ?? currentInterval.showHabitIntervalType,
      showHabitOnDays: dto.showHabitOnDays ?? currentInterval.showHabitOnDays,
      createdAt: customCreationDate ?? MockableDate.localNow(),
      isDeleted: false,
    );

    if (createNew) {
      return newInterval;
    } else {
      // Update the existing interval instead
      return newInterval.copyWith(id: currentInterval.id);
    }
  }

  Future<List<HabitInterval>> _handleIntervalCreation({
    required HabitModificationDto dto,
    HabitUnit? updatedUnit,
    HabitUnit? updatedGoalUnit,
    DateTime? customCreationDate,
  }) async {
    final currentInterval = dto.originalHabit.getCurrentInterval();

    if (currentInterval == null) {
      throw Exception('No active interval to update');
    }

    final intervalResult = await habitIntervalRepository.create(
      _constructNewInterval(
        dto: dto,
        currentInterval: currentInterval,
        createNew: true,
        updatedUnit: updatedUnit,
        updatedGoalUnit: updatedGoalUnit,
        customCreationDate: customCreationDate,
      ),
    );

    switch (intervalResult) {
      case Failure():
        // Trigger a rollback by throwing an exception
        throw Exception('Failed to create habit interval');
      case Success(:final value):
        return [...dto.originalHabit.habitIntervals, value];
    }
  }

  Future<void> _endCurrentInterval(
    HabitModificationDto dto, {
    DateTime? customEndDate,
  }) async {
    final currentInterval = dto.originalHabit.getCurrentInterval();

    if (currentInterval == null) {
      // Trigger a rollback by throwing an exception
      throw Exception('No active interval to update');
    }

    final updatedInterval = await habitIntervalRepository.update(
      currentInterval.copyWith(
        endDate: customEndDate ?? currentInterval.calculateEndDate(),
      ),
    );

    switch (updatedInterval) {
      case Failure():
        // Trigger a rollback by throwing an exception
        throw Exception('Failed to end current habit interval');
      case Success():
        return;
    }
  }
}
