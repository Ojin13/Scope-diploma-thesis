import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope/features/habits/domain/models/habit_icon.dart';
import 'package:scope/features/habits/domain/models/habit_interval.dart';
import 'package:scope/features/habits/domain/models/habit_unit.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_category_type.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_units_table.dart';
import 'package:scope_core/layers/domain/models/base_model.dart';
import 'package:scope_core/layers/domain/models/users/app_user.dart';
import 'package:scope_core/utils/mockable_date.dart';

part 'premade_habit.freezed.dart';

@freezed
abstract class PremadeHabit with _$PremadeHabit implements BaseModel {
  factory PremadeHabit({
    required String id,
    required String name,
    required String description,
    required bool isBadHabit,
    required UnitType acceptedUnitType,
    required HabitUnit habitUnit,
    required HabitCategoryType categoryType,
    required List<HabitInterval> habitIntervals,
    required HabitIconKey habitIcon,
    required bool isDeleted,
    @Default(false) bool isArchived,
    @Default(false) bool isGoalExclusive,
    String? bannerImageLocalPath,
    String? customBannerImageFilename,
    @Default(0) int numberOfUsers,
    AppUser? author,
    int? statStrength,
    int? statIntelligence,
    int? statSocial,
    int? statVitality,
    int? statClarity,
    int? statCharisma,
    int? statWillpower,
    DateTime? createdAt,
    DateTime? updatedAtUtc,
  }) = _PremadeHabit;

  // Provide default values for dynamic fields
  PremadeHabit._({DateTime? createdAt, DateTime? updatedAtUtc})
    : createdAt = createdAt ?? MockableDate.localNow(),
      updatedAtUtc = updatedAtUtc ?? MockableDate.utcNow();

  @override
  final DateTime createdAt;

  @override
  final DateTime updatedAtUtc;
}
