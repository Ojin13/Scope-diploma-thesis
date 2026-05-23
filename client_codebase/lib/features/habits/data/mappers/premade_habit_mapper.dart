import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope/features/habits/domain/models/habit_interval.dart';
import 'package:scope/features/habits/domain/models/habit_unit.dart';
import 'package:scope/features/habits/domain/models/premade_habit.dart';
import 'package:scope/features/habits/domain/services/habit_icon_service.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_category_type.dart';
import 'package:scope_core/layers/data/remote/dto/habits/premade_habit_dto.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/utils/mockable_date.dart';

class PremadeHabitMapper {
  static Future<PremadeHabit> toDomain(
    PremadeHabitsTableData entity,
    Future<String> Function(String) decryptFunction,
  ) async {
    return entity.toDomain(decryptFunction);
  }

  static Future<PremadeHabitsTableData> toEntity(
    PremadeHabit domain, {
    required bool isDeleted,
    required bool needsSync,
    required Future<String> Function(String) encryptFunction,
  }) async {
    return domain.toEntity(
      needsSync: needsSync,
      encryptFunction: encryptFunction,
    );
  }

  static PremadeHabitDto toDto(PremadeHabit domain) {
    return PremadeHabitDto(
      id: domain.id,
      name: domain.name,
      description: domain.description,
      isBadHabit: domain.isBadHabit,
      acceptedUnitType: domain.acceptedUnitType,
      unitId: domain.habitUnit.id,
      intervalId: domain.habitIntervals.isEmpty
          ? ''
          : domain.habitIntervals.first.id,
      categoryType: domain.categoryType,
      iconCode: domain.habitIcon.name,
      bannerImageLocalPath: domain.bannerImageLocalPath,
      customBannerImageFilename: domain.customBannerImageFilename,
      numberOfUsers: domain.numberOfUsers,
      authorId: domain.author?.id,
      statStrength: domain.statStrength,
      statIntelligence: domain.statIntelligence,
      statSocial: domain.statSocial,
      statVitality: domain.statVitality,
      statClarity: domain.statClarity,
      statCharisma: domain.statCharisma,
      statWillpower: domain.statWillpower,
      createdAt: domain.createdAt.toUtc(),
      updatedAt: domain.updatedAtUtc.toUtc(),
      isDeleted: domain.isDeleted,
      isArchived: domain.isArchived,
      isGoalExclusive: domain.isGoalExclusive,
    );
  }

  static PremadeHabit fromDto(PremadeHabitDto dto) {
    return PremadeHabit(
      id: dto.id,
      name: dto.name,
      description: dto.description,
      isBadHabit: dto.isBadHabit,
      acceptedUnitType: dto.acceptedUnitType,
      habitUnit: HabitUnit.empty(dto.unitId),
      categoryType: dto.categoryType,
      habitIntervals: [HabitInterval.empty(dto.intervalId)],
      habitIcon: HabitIconService.getIconByCode(dto.iconCode),
      bannerImageLocalPath: dto.bannerImageLocalPath,
      customBannerImageFilename: dto.customBannerImageFilename,
      numberOfUsers: dto.numberOfUsers,
      isDeleted: dto.isDeleted,
      isArchived: dto.isArchived,
      isGoalExclusive: dto.isGoalExclusive,
      author: dto.authorId == null ? null : AppUser.empty(dto.authorId!),
      statStrength: dto.statStrength,
      statIntelligence: dto.statIntelligence,
      statSocial: dto.statSocial,
      statVitality: dto.statVitality,
      statClarity: dto.statClarity,
      statCharisma: dto.statCharisma,
      statWillpower: dto.statWillpower,
      createdAt: dto.createdAt.toLocal(),
      updatedAtUtc: dto.updatedAt.toUtc(),
    );
  }
}

extension PremadeHabitsTableDataX on PremadeHabitsTableData {
  Future<PremadeHabit> toDomain(
    Future<String> Function(String) decryptFunction,
  ) async {
    return PremadeHabit(
      id: id,
      name: name,
      description: description,
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
      isBadHabit: isBadHabit,
      acceptedUnitType: acceptedUnitType,
      // repository hydrates unit, intervals and author later
      habitUnit: HabitUnit.empty(unitId),
      categoryType: categoryType,
      habitIntervals: [HabitInterval.empty(intervalId)],
      habitIcon: HabitIconService.getIconByCode(iconCode),
      bannerImageLocalPath: bannerImageLocalPath,
      customBannerImageFilename: customBannerImageFilename,
      numberOfUsers: numberOfUsers,
      isDeleted: isDeleted,
      isArchived: isArchived,
      isGoalExclusive: isGoalExclusive,
      author: authorId == null ? null : AppUser.empty(authorId!),
      statStrength: statStrength,
      statIntelligence: statIntelligence,
      statSocial: statSocial,
      statVitality: statVitality,
      statClarity: statClarity,
      statCharisma: statCharisma,
      statWillpower: statWillpower,
    );
  }
}

extension PremadeHabitX on PremadeHabit {
  Future<PremadeHabitsTableData> toEntity({
    required Future<String> Function(String) encryptFunction,
    bool needsSync = false,
  }) async {
    return PremadeHabitsTableData(
      id: id,
      name: name,
      description: description,
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
      isDeleted: isDeleted,
      isArchived: isArchived,
      isGoalExclusive: isGoalExclusive,
      needsSync: needsSync,
      isBadHabit: isBadHabit,
      acceptedUnitType: acceptedUnitType,
      unitId: habitUnit.id,
      categoryType: categoryType,
      intervalId: habitIntervals.isEmpty ? '' : habitIntervals.first.id,
      iconCode: habitIcon.name,
      bannerImageLocalPath: bannerImageLocalPath,
      customBannerImageFilename: customBannerImageFilename,
      numberOfUsers: numberOfUsers,
      authorId: author?.id,
      statStrength: statStrength,
      statIntelligence: statIntelligence,
      statSocial: statSocial,
      statVitality: statVitality,
      statClarity: statClarity,
      statCharisma: statCharisma,
      statWillpower: statWillpower,
    );
  }

  Habit toHabit(
    HabitUnit unit,
    HabitCategoryType categoryType,
    List<HabitInterval> intervals,
    String userId,
  ) {
    return Habit(
      id: createUuid(),
      name: name,
      description: description,
      isBadHabit: isBadHabit,
      premadeHabitId: id,
      isPublished: false,
      habitUnit: unit,
      categoryType: categoryType,
      habitIntervals: intervals,
      completionLogs: [],
      habitIcon: habitIcon,
      startDate: MockableDate.localNow(),
      isDeleted: isDeleted,
      statStrength: statStrength,
      statIntelligence: statIntelligence,
      statSocial: statSocial,
      statVitality: statVitality,
      statClarity: statClarity,
      statCharisma: statCharisma,
      statWillpower: statWillpower,
    );
  }
}
