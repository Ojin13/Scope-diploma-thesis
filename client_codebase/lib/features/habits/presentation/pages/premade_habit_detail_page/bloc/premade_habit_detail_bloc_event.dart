part of 'premade_habit_detail_bloc.dart';

@freezed
sealed class PremadeHabitDetailBlocEvent with _$PremadeHabitDetailBlocEvent {
  const factory PremadeHabitDetailBlocEvent.loadPremadeHabit(
    String premadeHabitId, {
    required bool isFromCache,
  }) = _LoadPremadeHabitEvent;
  const factory PremadeHabitDetailBlocEvent.deleteHabit(Habit habit) =
      _DeleteHabitEvent;
  const factory PremadeHabitDetailBlocEvent.resetHabit(Habit habit) =
      _ResetHabitEvent;
  const factory PremadeHabitDetailBlocEvent.unlinkPremadeHabit(Habit habit) =
      _UnlinkPremadeHabitEvent;

  const factory PremadeHabitDetailBlocEvent.goalSettingsUpdate(
    GoalSettingsUpdateDto dto,
  ) = _GoalSettingsUpdateEvent;

  const factory PremadeHabitDetailBlocEvent.createHabitFromCache(
    CreateHabitFromCacheDto dto,
  ) = _CreateHabitFromCacheEvent;
}

class GoalSettingsUpdateDto {
  GoalSettingsUpdateDto({
    required this.goalValue,
    required this.perIntervalType,
    required this.showHabitIntervalType,
    required this.selectedDays,
    this.selectedUnit,
  });
  final int goalValue;
  final GoalIntervalType perIntervalType;
  final ShowHabitIntervalType showHabitIntervalType;
  final List<int> selectedDays;

  // may differ from the seeded unit, used to convert values before matching projections
  final HabitUnit? selectedUnit;
}

class CreateHabitFromCacheDto {
  CreateHabitFromCacheDto({
    required this.premadeHabitId,
    required this.name,
    required this.description,
    required this.isBadHabit,
    required this.goalIntervalType,
    required this.showHabitIntervalType,
    required this.showHabitOnDays,
    required this.completionGoal,
    required this.iconCode,
    required this.startDate,
    required this.categoryType,
    this.endDate,
    this.linkToGoalId,
    this.reminderMinuteOfDay,
  });
  final String premadeHabitId;
  final String name;
  final String description;
  final bool isBadHabit;
  final GoalIntervalType goalIntervalType;
  final ShowHabitIntervalType showHabitIntervalType;
  final String showHabitOnDays;
  final double completionGoal;
  final String iconCode;
  final DateTime startDate;
  final DateTime? endDate;
  final HabitCategoryType categoryType;
  final String? linkToGoalId;
  final int? reminderMinuteOfDay;
}
