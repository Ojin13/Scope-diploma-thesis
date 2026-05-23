part of 'habit_timeline_bloc.dart';

@freezed
sealed class HabitTimelineBlocEvent with _$HabitTimelineBlocEvent {
  const factory HabitTimelineBlocEvent.watchHabits() = _WatchHabitsEvent;
  const factory HabitTimelineBlocEvent.searchHabits(String query) =
      _SearchHabitsEvent;
}
