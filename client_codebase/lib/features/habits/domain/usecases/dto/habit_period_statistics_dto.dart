import 'package:freezed_annotation/freezed_annotation.dart';

part 'habit_period_statistics_dto.freezed.dart';

@freezed
sealed class HabitPeriodStatisticsDto with _$HabitPeriodStatisticsDto {
  const factory HabitPeriodStatisticsDto({
    required double totalCompletions,
    required double averagePerDay,
    required int daysInPeriod,
    required DateTime startDate,
    required DateTime endDate,
  }) = _HabitPeriodStatisticsDto;
}
