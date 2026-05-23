part of 'habit_bloc.dart';

@freezed
sealed class HabitBlocEvent with _$HabitBlocEvent {
  const factory HabitBlocEvent.createHabit(HabitCreationDto dto) =
      _CreateHabitEvent;
  const factory HabitBlocEvent.updateHabit(HabitModificationDto dto) =
      _UpdateHabitEvent;
  const factory HabitBlocEvent.updatePublishedHabit(
    UpdatePublishedHabitDto dto,
  ) = _UpdatePublishedHabitEvent;
  const factory HabitBlocEvent.archivePublishedHabit(String premadeHabitId) =
      _ArchivePublishedHabitEvent;
  const factory HabitBlocEvent.watchHabits() = _WatchHabitsEvent;
  const factory HabitBlocEvent.clearLastCreatedHabitId() =
      _ClearLastCreatedHabitIdEvent;
}
