part of 'habit_timeline_bloc.dart';

enum HabitTimelineBlocStatus { loading, loaded, error }

@freezed
sealed class HabitTimelineBlocState with _$HabitTimelineBlocState {
  const factory HabitTimelineBlocState({
    @Default([]) List<HabitWithStatus> habitsForDate,
    @Default([]) List<HabitWithStatus> searchResults,
    @Default('') String searchQuery,
    @Default([]) List<Habit> allHabits,
    @Default(HabitTimelineBlocStatus.loading)
    HabitTimelineBlocStatus blocStatus,
  }) = _HabitTimelineBlocState;
}
