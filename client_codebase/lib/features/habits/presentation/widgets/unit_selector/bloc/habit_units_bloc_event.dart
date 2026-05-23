part of 'habit_units_bloc.dart';

@freezed
sealed class HabitUnitsBlocEvent with _$HabitUnitsBlocEvent {
  const factory HabitUnitsBlocEvent.watchUnits() = _WatchHabitUnitsEvent;
}
