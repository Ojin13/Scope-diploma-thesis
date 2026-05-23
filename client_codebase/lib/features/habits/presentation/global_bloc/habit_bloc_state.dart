part of 'habit_bloc.dart';

enum GlobalHabitBlocStatus { loading, loaded, error }

@freezed
sealed class HabitBlocState with _$HabitBlocState {
  const factory HabitBlocState({
    @Default([]) List<Habit> habits,
    @Default(GlobalHabitBlocStatus.loading) GlobalHabitBlocStatus status,
    String? lastCreatedHabitId,
  }) = _HabitBlocState;
}
