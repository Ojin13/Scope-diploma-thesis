import 'package:injectable/injectable.dart';
import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope/features/habits/domain/repository/habit_repository.dart';
import 'package:scope/features/habits/domain/services/habit_service.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_intervals_table.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/mockable_date.dart';
import 'package:scope_core/utils/result.dart';

// shared helper for schedule and cancel reminder use cases
@injectable
class HabitCompletionChecker {
  HabitCompletionChecker(this._habitRepository);

  final HabitRepository _habitRepository;

  // emptyMeansCompleted true returns true when there are no daily habits
  // schedule uses true, cancel uses false
  Future<bool> areAllDailyHabitsCompleted({
    bool emptyMeansCompleted = true,
  }) async {
    final today = MockableDate.localNow();
    final habits = await getHydratedHabitsSnapshot();
    if (habits == null) {
      return false;
    }

    final habitService = HabitService();
    final habitsForTodayResult = habitService.getHabitsForDay(
      allHabits: habits,
      date: today,
    );

    switch (habitsForTodayResult) {
      case Failure():
        return false;
      case Success(:final value):
        final dailyHabits = value.where((habit) {
          final interval = habit.getIntervalForDate(today);
          return interval != null &&
              interval.goalIntervalType == GoalIntervalType.perDay;
        }).toList();

        if (dailyHabits.isEmpty) {
          return emptyMeansCompleted;
        }

        for (final habit in dailyHabits) {
          final completedResult = habitService.isHabitCompletedForDay(
            habit: habit,
            date: today,
          );
          if (completedResult is Failure ||
              !(completedResult as Success<bool>).value) {
            return false;
          }
        }
        return true;
    }
  }

  Future<List<Habit>?> getHydratedHabitsSnapshot() async {
    final streamResult = _habitRepository.getHydratedStream();
    switch (streamResult) {
      case Failure(:final message):
        LoggerService.logError(
          'Failed to get habits snapshot: $message',
        );
        return null;
      case Success(:final value):
        return value.first;
    }
  }
}
