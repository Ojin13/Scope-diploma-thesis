part of 'custom_habit_unit_bloc.dart';

@freezed
sealed class CustomHabitUnitBlocState with _$CustomHabitUnitBlocState {
  const factory CustomHabitUnitBlocState({
    @Default([]) List<HabitUnit> customUnits,
    @Default([]) List<String> habitsUsingSelectedCustomUnit,
  }) = _CustomHabitUnitBlocState;
}
