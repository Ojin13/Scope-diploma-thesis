import 'package:injectable/injectable.dart';
import 'package:scope/features/habits/domain/models/habit_completion_statistics.dart';
import 'package:scope/features/habits/domain/repository/habit_repository.dart';
import 'package:scope/features/habits/domain/usecases/dto/journal_habit_statistics_dto.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class GetHabitStatisticsForJournalSuggestionUsecase
    implements
        UseCase<
          Stream<List<HabitCompletionStatistics>>,
          JournalHabitStatisticsDto
        > {
  GetHabitStatisticsForJournalSuggestionUsecase(this.habitRepository);
  final HabitRepository habitRepository;

  @override
  Future<Result<Stream<List<HabitCompletionStatistics>>>> call(
    JournalHabitStatisticsDto dto,
  ) async {
    try {
      final habitStream = habitRepository.getHydratedStream().getValue();

      if (habitStream == null) {
        const msg = 'Failed to fetch habit stream for journal suggestions';
        LoggerService.logError(msg);
        return const Failure(msg);
      }

      // Get time period boundaries
      final DateTime startTime;
      final DateTime endTime;
      final timeValue = dto.timePeriod.timeValue;

      switch (dto.timePeriod.timePeriodType) {
        case TimePeriodType.day:
          startTime = timeValue.getStartOfDay();
          endTime = timeValue.getEndOfDay();
        case TimePeriodType.week:
          startTime = timeValue.getStartOfWeek();
          endTime = timeValue.getEndOfWeek();
        case TimePeriodType.month:
          startTime = timeValue.getStartOfMonth();
          endTime = timeValue.getEndOfMonth();
        case TimePeriodType.year:
          startTime = timeValue.getStartOfYear();
          endTime = timeValue.getEndOfYear();
      }

      // Transform the stream to calculate statistics
      final statisticsStream = habitStream.map((habits) {
        final statistics = <HabitCompletionStatistics>[];

        for (final habit in habits) {
          // Filter completion logs within the time period
          final logsInPeriod = habit.completionLogs.where((log) {
            return !log.isDeleted &&
                log.logTime.isBetween(start: startTime, end: endTime);
          }).toList();

          // Only include habits with at least one completion in the period
          if (logsInPeriod.isNotEmpty) {
            // Sum up all log values
            final totalValue = logsInPeriod.fold<double>(
              0,
              (sum, log) => sum + log.logValue,
            );

            statistics.add(
              HabitCompletionStatistics(
                habitId: habit.id,
                habitName: habit.name,
                totalValue: totalValue,
                unit: habit.habitUnit,
                completionCount: logsInPeriod.length,
              ),
            );
          }
        }

        // Sort by total value descending (most completions first)
        statistics.sort((a, b) => b.totalValue.compareTo(a.totalValue));

        return statistics;
      });

      return Success(statisticsStream);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to fetch habit statistics for journal suggestions';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
