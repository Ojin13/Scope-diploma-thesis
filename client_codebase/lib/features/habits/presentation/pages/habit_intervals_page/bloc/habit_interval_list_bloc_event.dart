part of 'habit_interval_list_bloc.dart';

@freezed
sealed class HabitIntervalListBlocEvent with _$HabitIntervalListBlocEvent {
  const factory HabitIntervalListBlocEvent.watchHabit(String habitId) =
      _WatchHabitEvent;
}
