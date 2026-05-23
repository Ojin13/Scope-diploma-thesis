import 'package:injectable/injectable.dart';
import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope/features/habits/domain/models/habit_interval.dart';
import 'package:scope/features/habits/domain/repository/habit_completion_log_repository.dart';
import 'package:scope/features/habits/domain/repository/habit_interval_repository.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_intervals_table.dart';
import 'package:scope_core/layers/domain/unit_of_work.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/mockable_date.dart';

@injectable
class ResetHabitUseCase implements UseCase<void, Habit> {
  ResetHabitUseCase({
    required this.habitIntervalRepository,
    required this.habitCompletionLogRepository,
    required UnitOfWork unitOfWork,
  }) : _unitOfWork = unitOfWork;
  final HabitIntervalRepository habitIntervalRepository;
  final HabitCompletionLogRepository habitCompletionLogRepository;
  final UnitOfWork _unitOfWork;

  @override
  Future<Result<void>> call(Habit habit) async {
    LoggerService.logDebug('ResetHabitUseCase: resetting habit=${habit.id}');
    try {
      return await _unitOfWork.transaction(() async {
        // 1. Get current interval settings before deletion
        final currentInterval = habit.getCurrentInterval();
        if (currentInterval == null) {
          throw Exception('No current interval found for habit');
        }

        // 2. Delete all completion logs
        final logDeletionResult = await habitCompletionLogRepository
            .deleteHabitCompletionLogs(habit.id);
        if (logDeletionResult is Failure) {
          throw Exception('Failed to delete habit completion logs');
        }

        LoggerService.logDebug(
          'Deleted all completion logs for habit: ${habit.id}',
        );

        // 3. Delete all habit intervals
        final intervalDeletionResult = await habitIntervalRepository
            .deleteHabitIntervals(habit.id);
        if (intervalDeletionResult is Failure) {
          throw Exception('Failed to delete habit intervals');
        }

        LoggerService.logDebug('Deleted all intervals for habit: ${habit.id}');

        // 4. Create new interval starting from today with same settings
        final startDate = _calculateStartDate(currentInterval.goalIntervalType);

        final newInterval = HabitInterval(
          id: createUuid(),
          habitId: habit.id,
          goalIntervalType: currentInterval.goalIntervalType,
          showHabitIntervalType: currentInterval.showHabitIntervalType,
          showHabitOnDays: currentInterval.showHabitOnDays,
          habitUnitId: currentInterval.habitUnitId,
          completionGoal: currentInterval.completionGoal,
          goalUnitId: currentInterval.goalUnitId,
          endDate: currentInterval.endDate,
          startDate: startDate,
          createdAt: MockableDate.localNow(),
          isDeleted: false,
        );

        final intervalCreationResult = await habitIntervalRepository.create(
          newInterval,
        );
        if (intervalCreationResult is Failure) {
          throw Exception('Failed to create new habit interval');
        }

        LoggerService.logDebug(
          'Created new interval for habit: ${habit.id} starting from $startDate',
        );

        return const Success(null);
      });
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to reset habit';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  DateTime _calculateStartDate(GoalIntervalType goalIntervalType) {
    switch (goalIntervalType) {
      case GoalIntervalType.perDay:
        return MockableDate.localNow().getStartOfDay();
      case GoalIntervalType.perWeek:
        return MockableDate.localNow().getStartOfWeek();
      case GoalIntervalType.perMonth:
        return MockableDate.localNow().getStartOfMonth();
    }
  }
}
