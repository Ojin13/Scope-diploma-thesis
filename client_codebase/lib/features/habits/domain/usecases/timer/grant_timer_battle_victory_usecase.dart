import 'package:injectable/injectable.dart';
import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope/features/habits/domain/models/habit_completion_log.dart';
import 'package:scope/features/habits/domain/repository/habit_completion_log_repository.dart';
import 'package:scope/features/habits/domain/repository/habit_repository.dart';
import 'package:scope/features/habits/domain/services/experience_service.dart';
import 'package:scope/features/habits/domain/services/streak_service.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/mockable_date.dart';

@injectable
class GrantTimerBattleVictoryUseCase implements UseCase<int, String> {
  GrantTimerBattleVictoryUseCase(
    this._completionLogRepository,
    this._habitRepository,
  );

  final HabitCompletionLogRepository _completionLogRepository;
  final HabitRepository _habitRepository;

  // Returns the bonus XP granted (0 if the daily cap was already reached
  // or no eligible completion log exists for today).
  @override
  Future<Result<int>> call(String habitId) async {
    try {
      final habit = await _loadHabit(habitId);
      if (habit == null) {
        return const Failure('Habit not found');
      }

      final today = MockableDate.localNow();

      // Read logs directly from the log repo (snapshot, not the hydrated
      // habit stream) to remove any chance of stale data after the previous
      // update.
      final allLogsResult = await _completionLogRepository.getSnapshot();
      final List<HabitCompletionLog> allLogs;
      switch (allLogsResult) {
        case Success(:final value):
          allLogs = value;
        case Failure(:final message):
          LoggerService.logError(
            'GrantTimerBattleVictoryUseCase: failed to load completion log '
            'snapshot: $message',
          );
          return const Failure('Failed to load completion logs');
      }

      final todaysLogs = allLogs
          .where(
            (log) =>
                log.habitId == habitId &&
                log.logTime.isSameDay(today) &&
                !log.isDeleted,
          )
          .toList();

      // Bonus is once per habit per day. If any earlier fight today already
      // burned the slot, bail out.
      final alreadyGranted = todaysLogs.any((log) => log.wonTimerBattle);
      if (alreadyGranted) {
        return const Success(0);
      }

      // The just-created completion log from the timer flow is the freshest
      // one with logTime today.
      todaysLogs.sort((a, b) => b.logTime.compareTo(a.logTime));
      final targetLog = todaysLogs.firstOrNull;
      if (targetLog == null) {
        const msg =
            'No completion log found for today, cannot grant timer victory';
        LoggerService.logDebug(msg);
        return const Failure(msg);
      }

      final consecutiveResult = StreakService()
          .getNumberOfConsecutiveShowDaysWithLogs(habit, today);
      final consecutiveDays = switch (consecutiveResult) {
        Success(:final value) => value,
        Failure() => 0,
      };

      // Re-uses the same formula a regular completion uses. Forces
      // alreadyGotExpToday to false so we get a full bonus value, since
      // the daily cap on this kind of grant is enforced by wonTimerBattle.
      final bonus = ExperienceService.calculateExperienceForHabitCompletion(
        consecutiveDaysWithLogs: consecutiveDays,
        alreadyGotExpToday: false,
        grantBonus: true,
      );

      if (bonus <= 0) {
        return const Success(0);
      }

      final updated = targetLog.copyWith(
        wonTimerBattle: true,
        gainedExperience: targetLog.gainedExperience + bonus,
      );
      final updateResult = await _completionLogRepository.update(updated);

      switch (updateResult) {
        case Success():
          LoggerService.logDebug(
            'Granted habit timer victory bonus: habitId=$habitId '
            'logId=${targetLog.id} bonusXp=$bonus',
          );
          return Success(bonus);
        case Failure(:final message):
          LoggerService.logError(
            'Failed to update completion log with timer victory: $message',
          );
          return const Failure('Failed to grant timer victory bonus');
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to grant timer victory bonus';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  Future<Habit?> _loadHabit(String habitId) async {
    final hydratedResult = _habitRepository.getHydratedStream();
    switch (hydratedResult) {
      case Success(:final value):
        final habits = await value.first;
        for (final habit in habits) {
          if (habit.id == habitId) return habit;
        }
        return null;
      case Failure(:final message):
        LoggerService.logError(
          'Failed to load habits for timer victory: $message',
        );
        return null;
    }
  }
}
