part of 'habit_interval_list_bloc.dart';

enum HabitIntervalListBlocStatus { loading, loaded, error }

@freezed
sealed class HabitIntervalListBlocState with _$HabitIntervalListBlocState {
  const factory HabitIntervalListBlocState({
    @Default(HabitIntervalListBlocStatus.loading)
    HabitIntervalListBlocStatus blocStatus,
    Habit? habit,
    @Default([]) List<HabitInterval> intervals,
  }) = _HabitIntervalListBlocState;
}
