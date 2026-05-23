import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope/features/habits/domain/usecases/dto/sealed_unit_type.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_category_type.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_intervals_table.dart';

class HabitModificationDto {
  HabitModificationDto({
    required this.originalHabit,
    required this.fromNowOn,
    this.name,
    this.description,
    this.premadeHabitId,
    this.categoryType,
    this.goalIntervalType,
    this.showHabitIntervalType,
    this.showHabitOnDays,
    this.completionGoal,
    this.habitUnitChoice,
    this.goalUnitChoice,
    this.iconCode,
    this.endDate,
    this.statStrength,
    this.statIntelligence,
    this.statSocial,
    this.statVitality,
    this.statClarity,
    this.statCharisma,
    this.statWillpower,
    this.reminderMinuteOfDay,
    this.clearReminder = false,
    this.clearEndDate = false,
  });
  final Habit originalHabit;
  final String? name;
  final String? description;
  final String? premadeHabitId;
  final HabitCategoryType? categoryType;
  final GoalIntervalType? goalIntervalType;
  final ShowHabitIntervalType? showHabitIntervalType;
  final String? showHabitOnDays;
  final double? completionGoal;
  final HabitUnitChoice? habitUnitChoice;
  final HabitUnitChoice? goalUnitChoice;

  final String? iconCode;
  final bool fromNowOn;
  final DateTime? endDate;
  final int? statStrength;
  final int? statIntelligence;
  final int? statSocial;
  final int? statVitality;
  final int? statClarity;
  final int? statCharisma;
  final int? statWillpower;
  final int? reminderMinuteOfDay;
  final bool clearReminder;

  // true clears endDate to un-retire, false leaves a null endDate untouched
  final bool clearEndDate;
}
