import 'package:scope_core/layers/data/local/tables/habits/habit_category_type.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_intervals_table.dart';

// unit cannot change once published
class UpdatePublishedHabitDto {
  const UpdatePublishedHabitDto({
    required this.premadeHabitId,
    required this.habitName,
    required this.description,
    required this.isBadHabit,
    required this.iconCode,
    required this.categoryType,
    required this.goalIntervalType,
    required this.showHabitIntervalType,
    required this.showHabitOnDays,
    required this.completionGoal,
    this.statStrength,
    this.statIntelligence,
    this.statSocial,
    this.statVitality,
    this.statClarity,
    this.statCharisma,
    this.statWillpower,
  });
  final String premadeHabitId;
  final String habitName;
  final String description;
  final bool isBadHabit;
  final String iconCode;
  final HabitCategoryType categoryType;
  final GoalIntervalType goalIntervalType;
  final ShowHabitIntervalType showHabitIntervalType;
  final String showHabitOnDays;
  final double completionGoal;
  final int? statStrength;
  final int? statIntelligence;
  final int? statSocial;
  final int? statVitality;
  final int? statClarity;
  final int? statCharisma;
  final int? statWillpower;
}
