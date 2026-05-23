part of 'premade_habit_detail_bloc.dart';

enum PremadeHabitDetailBlocStatus { initial, loading, loaded, error }

@freezed
sealed class PremadeHabitDetailBlocState with _$PremadeHabitDetailBlocState {
  const factory PremadeHabitDetailBlocState({
    @Default(PremadeHabitDetailBlocStatus.initial)
    PremadeHabitDetailBlocStatus status,
    PremadeHabit? premadeHabit,
    Habit? existingHabit,
    @Default({})
    Map<ProjectionTimePeriod, List<HabitCompletionProjection>>
    projectionsByPeriod,
    String? errorMessage,
    @Default(0) double projectedNumberOfCompletionsPerMonth,
    @Default(0) double projectedNumberOfCompletionsPerSixMonths,
    @Default(0) double projectedNumberOfCompletionsPerYear,
    @Default(0) double projectedNumberOfCompletionsPerFiveYears,
    @Default(0) double projectedNumberOfCompletionsPerTenYears,
    @Default('') String projectionDescriptionPerMonth,
    @Default('') String projectionDescriptionPerSixMonths,
    @Default('') String projectionDescriptionPerYear,
    @Default('') String projectionDescriptionPerFiveYears,
    @Default('') String projectionDescriptionPerTenYears,
    String? createdHabitId,
    String? unlinkedHabitId,
  }) = _PremadeHabitDetailBlocState;
}
