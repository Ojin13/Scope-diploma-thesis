import 'package:scope/features/habits/domain/models/habit_interval.dart';
import 'package:scope/features/habits/domain/models/habit_unit.dart';
import 'package:scope/features/habits/domain/models/premade_habit.dart';
import 'package:scope/features/habits/domain/services/habit_icon_service.dart';
import 'package:scope_core/layers/data/remote/dto/habits/get_all_custom_premade_habits_response_dto.dart';
import 'package:scope_core/scope_core.dart';

class CustomPremadeHabitMapper {
  static PremadeHabit toDomain(CustomPremadeHabitDto dto) {
    return PremadeHabit(
      id: dto.id,
      name: dto.name,
      description: dto.description,
      isBadHabit: dto.isBadHabit,
      acceptedUnitType: dto.acceptedUnitType,
      habitUnit: unitToDomain(dto.unit),
      categoryType: dto.categoryType,
      habitIntervals: [intervalToDomain(dto.interval)],
      habitIcon: HabitIconService.getIconByCode(dto.iconCode),
      customBannerImageFilename: dto.customBannerImageFilename,
      numberOfUsers: dto.numberOfUsers,
      statStrength: dto.statStrength,
      statIntelligence: dto.statIntelligence,
      statSocial: dto.statSocial,
      statVitality: dto.statVitality,
      statClarity: dto.statClarity,
      statCharisma: dto.statCharisma,
      statWillpower: dto.statWillpower,
      isDeleted: dto.isDeleted,
      author: AppUser.empty(dto.authorId),
      createdAt: dto.createdAt.toLocal(),
      updatedAtUtc: dto.updatedAt.toUtc(),
    );
  }

  static HabitInterval intervalToDomain(CustomPremadeHabitIntervalDto dto) {
    return HabitInterval(
      id: dto.id,
      habitId: dto.habitId,
      goalIntervalType: dto.goalIntervalType,
      showHabitIntervalType: dto.showHabitIntervalType,
      showHabitOnDays: dto.showHabitOnDays,
      startDate: dto.startDate.toLocal(),
      endDate: dto.endDate?.toLocal(),
      completionGoal: dto.completionGoal,
      isGlobal: dto.isGlobal,
      habitUnitId: dto.habitUnitId,
      goalUnitId: dto.goalUnitId,
      isTemplate: dto.isTemplate,
      isDeleted: dto.isDeleted,
      createdAt: dto.createdAt.toLocal(),
      updatedAtUtc: dto.updatedAt.toUtc(),
    );
  }

  // template units have no userId since isGlobal is false or isTemplate is true
  static HabitUnit unitToDomain(CustomPremadeHabitUnitDto dto) {
    return HabitUnit(
      id: dto.id,
      name: dto.name,
      unitType: dto.unitType,
      isGlobal: dto.isGlobal,
      isArchived: dto.isArchived,
      isTemplate: dto.isTemplate,
      isClonedFromPremade: dto.isClonedFromPremade,
      isDeleted: dto.isDeleted,
      createdAt: dto.createdAt.toLocal(),
      updatedAtUtc: dto.updatedAt.toUtc(),
    );
  }

  // clones a template unit into a user-owned unit with a fresh id
  // isClonedFromPremade keeps name unencrypted and hides it from UI selectors
  static HabitUnit createClonedUnit({
    required CustomPremadeHabitUnitDto dto,
    required String premadeHabitId,
  }) {
    final newId = createUuid();
    return HabitUnit(
      id: newId,
      name: dto.name,
      unitType: dto.unitType,
      isClonedFromPremade: true,
      isDeleted: false,
    );
  }
}
