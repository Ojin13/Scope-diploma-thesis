import 'package:drift/drift.dart';
import 'package:scope_core/layers/data/local/tables/base_table.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_category_type.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_intervals_table.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_units_table.dart';

class PremadeHabitsTable extends BaseTable {
  TextColumn get name => text()();
  TextColumn get description => text()();
  BoolColumn get isBadHabit => boolean().withDefault(const Constant(false))();
  TextColumn get acceptedUnitType => textEnum<UnitType>()();
  TextColumn get unitId =>
      text().references(HabitUnitsTable, #id, initiallyDeferred: true)();
  TextColumn get intervalId =>
      text().references(HabitIntervalsTable, #id, initiallyDeferred: true)();

  TextColumn get categoryType => textEnum<HabitCategoryType>()();
  TextColumn get iconCode => text()();
  TextColumn get bannerImageLocalPath => text().nullable()();
  TextColumn get customBannerImageFilename => text().nullable()();
  IntColumn get numberOfUsers => integer().withDefault(const Constant(0))();
  TextColumn get authorId => text().nullable()();
  BoolColumn get isArchived => boolean().withDefault(const Constant(false))();
  BoolColumn get isGoalExclusive =>
      boolean().withDefault(const Constant(false))();
  IntColumn get statStrength =>
      integer().nullable().withDefault(const Constant(null))();
  IntColumn get statIntelligence =>
      integer().nullable().withDefault(const Constant(null))();
  IntColumn get statSocial =>
      integer().nullable().withDefault(const Constant(null))();
  IntColumn get statVitality =>
      integer().nullable().withDefault(const Constant(null))();
  IntColumn get statClarity =>
      integer().nullable().withDefault(const Constant(null))();
  IntColumn get statCharisma =>
      integer().nullable().withDefault(const Constant(null))();
  IntColumn get statWillpower =>
      integer().nullable().withDefault(const Constant(null))();
}
