import 'package:scope/features/habits/domain/usecases/dto/sealed_unit_type.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_category_type.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_intervals_table.dart';

class HabitCreationDto {
  HabitCreationDto({
    required this.name,
    required this.description,
    required this.isBadHabit,
    required this.goalIntervalType,
    required this.showHabitIntervalType,
    required this.showHabitOnDays,
    required this.completionGoal,
    required this.habitUnitChoice,
    required this.goalUnitChoice,
    required this.iconCode,
    required this.startDate,
    required this.category,
    this.premadeHabitId,
    this.endDate,
    this.statStrength,
    this.statIntelligence,
    this.statSocial,
    this.statVitality,
    this.statClarity,
    this.statCharisma,
    this.statWillpower,
    this.reminderMinuteOfDay,
    this.linkToGoalId,
  });
  final String name;
  final String description;
  final bool isBadHabit;
  final GoalIntervalType goalIntervalType;
  final ShowHabitIntervalType showHabitIntervalType;
  final String showHabitOnDays;
  final double completionGoal;
  final HabitUnitChoice habitUnitChoice;
  final HabitUnitChoice goalUnitChoice;
  final String iconCode;
  final String? premadeHabitId;
  final DateTime startDate;
  final DateTime? endDate;
  final HabitCategoryType category;
  final int? statStrength;
  final int? statIntelligence;
  final int? statSocial;
  final int? statVitality;
  final int? statClarity;
  final int? statCharisma;
  final int? statWillpower;
  final int? reminderMinuteOfDay;
  final String? linkToGoalId;
}
