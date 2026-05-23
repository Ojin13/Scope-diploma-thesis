part of 'habit_detail_bloc.dart';

enum HabitDetailBlocStatus { loading, loaded, error }

@freezed
sealed class HabitDetailBlocState with _$HabitDetailBlocState {
  const factory HabitDetailBlocState({
    required DateTime selectedDate,
    @Default(HabitDetailBlocStatus.loading) HabitDetailBlocStatus blocStatus,
    HabitWithStatus? habitForDate,
    bool? existsOnPrevDay, // Determined by habit start day
    bool? existsOnNextDay, // Determined by habit end day
    double? totalCompletions,
    int? currentStreak,
    int? longestStreak,
    GoalIntervalType? longestStreakIntervalType,
  }) = _HabitDetailBlocState;
}
