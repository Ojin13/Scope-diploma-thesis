part of 'custom_habit_unit_bloc.dart';

@freezed
sealed class CustomHabitUnitBlocEvent with _$CustomHabitUnitBlocEvent {
  const factory CustomHabitUnitBlocEvent.watchCustomUnits() =
      _WatchCustomUnitsEvent;
  const factory CustomHabitUnitBlocEvent.watchHabitsUsingUnit(String unitId) =
      _WatchHabitsUsingUnitEvent;
  const factory CustomHabitUnitBlocEvent.createHabitUnit(
    HabitUnitCreationDto dto,
  ) = _CreateHabitUnitEvent;
  const factory CustomHabitUnitBlocEvent.updateHabitUnit(
    HabitUnitUpdateDto dto,
  ) = _UpdateHabitUnitEvent;
  const factory CustomHabitUnitBlocEvent.deleteHabitUnit(HabitUnit unit) =
      _DeleteHabitUnitEvent;
  const factory CustomHabitUnitBlocEvent.undoHabitUnitDeletion(HabitUnit unit) =
      _UndoHabitUnitDeletionEvent;
}
