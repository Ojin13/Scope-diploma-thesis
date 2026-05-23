import 'package:injectable/injectable.dart';
import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope/features/habits/domain/models/habit_with_status.dart';
import 'package:scope/features/habits/domain/repository/habit_repository.dart';
import 'package:scope/features/habits/domain/services/habit_service.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class GetHabitsForDay
    implements SyncUseCase<Stream<List<HabitWithStatus>>, DateTime> {
  GetHabitsForDay(this.habitRepository);
  HabitRepository habitRepository;

  // failures during mapping emit null which get filtered out, keeps UI simple
  @override
  Result<Stream<List<HabitWithStatus>>> call(DateTime date) {
    try {
      final result = habitRepository.getHydratedStream();

      switch (result) {
        case Failure(:final message):
          return Failure(message);
        case Success(:final value):
          {
            final habitService = HabitService();
            final habitStream = value;

            final resultStream = habitStream
                .map((habits) {
                  final habitsForDayResult = habitService.getHabitsForDay(
                    allHabits: habits,
                    date: date,
                  );

                  switch (habitsForDayResult) {
                    case Failure():
                      {
                        LoggerService.logError(
                          'Failed to filter habits for day. Skipping stream emission.',
                        );
                        return null;
                      }
                    case Success(:final value):
                      {
                        final statusResult = _handleHabitStatus(
                          habitService: habitService,
                          habitsForDay: value,
                          date: date,
                        );

                        switch (statusResult) {
                          case Failure():
                            LoggerService.logError(
                              'Failed to get habit statuses for day. Skipping stream emission.',
                            );
                            return null;
                          case Success(:final value):
                            return value;
                        }
                      }
                  }
                })
                .where((habits) => habits != null)
                .cast<List<HabitWithStatus>>();

            return Success(resultStream);
          }
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to fetch habits for day';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  Result<List<HabitWithStatus>> _handleHabitStatus({
    required HabitService habitService,
    required List<Habit> habitsForDay,
    required DateTime date,
  }) {
    try {
      final habitsWithStatus = <HabitWithStatus>[];

      for (final habit in habitsForDay) {
        final statusResult = habitService.getHabitStatusForDay(
          habit: habit,
          date: date,
        );

        final status = statusResult;

        switch (status) {
          case Failure():
            LoggerService.logWarning(
              'Failed to get status for habit on given day. Skipping habit',
            );
          case Success(:final value):
            habitsWithStatus.add(
              HabitWithStatus(habit: habit, habitStatus: value),
            );
        }
      }

      return Success(habitsWithStatus);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to determine habit statuses for day';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
