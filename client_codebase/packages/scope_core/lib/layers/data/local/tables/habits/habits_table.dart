import 'package:drift/drift.dart';
import 'package:scope_core/layers/data/local/tables/base_table.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_category_type.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_units_table.dart';
import 'package:scope_core/layers/data/local/tables/habits/premade_habits_table.dart';
import 'package:scope_core/layers/data/local/tables/users/users_table.dart';

class HabitsTable extends BaseTable {
  TextColumn get name => text()();
  TextColumn get description => text()();
  BoolColumn get isBadHabit => boolean().withDefault(const Constant(false))();

  TextColumn get premadeHabitId => text().nullable().references(
    PremadeHabitsTable,
    #id,
    initiallyDeferred: true,
    onDelete: KeyAction.setNull,
  )();
  BoolColumn get isPublished => boolean().withDefault(const Constant(false))();
  TextColumn get unitId =>
      text().references(HabitUnitsTable, #id, initiallyDeferred: true)();

  TextColumn get userId =>
      text().references(UsersTable, #id, initiallyDeferred: true)();
  TextColumn get categoryType => textEnum<HabitCategoryType>()();
  TextColumn get iconCode => text()();
  DateTimeColumn get startDate => dateTime()();
  DateTimeColumn get endDate =>
      dateTime().nullable().withDefault(const Constant(null))();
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
  IntColumn get reminderMinuteOfDay =>
      integer().nullable().withDefault(const Constant(null))();
}
