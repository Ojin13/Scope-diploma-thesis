import 'package:drift/drift.dart';
import 'package:scope_core/layers/data/local/tables/base_table.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_units_table.dart';
import 'package:scope_core/layers/data/local/tables/habits/habits_table.dart';
import 'package:scope_core/layers/data/local/tables/users/users_table.dart';

enum GoalIntervalType { perDay, perWeek, perMonth }

// TODO(dev): Add interval like every X days
enum ShowHabitIntervalType { daily, monthly }

class HabitIntervalsTable extends BaseTable {
  TextColumn get goalIntervalType => textEnum<GoalIntervalType>()();
  TextColumn get showHabitIntervalType => textEnum<ShowHabitIntervalType>()();
  TextColumn get showHabitOnDays => text()();
  DateTimeColumn get startDate => dateTime()();
  DateTimeColumn get endDate =>
      dateTime().nullable().withDefault(const Constant(null))();
  RealColumn get completionGoal => real()();
  BoolColumn get isGlobal => boolean().withDefault(const Constant(false))();
  TextColumn get habitId =>
      text().nullable().references(HabitsTable, #id, initiallyDeferred: true)();

  TextColumn get habitUnitId =>
      text().references(HabitUnitsTable, #id, initiallyDeferred: true)();
  TextColumn get goalUnitId =>
      text().references(HabitUnitsTable, #id, initiallyDeferred: true)();
  TextColumn get userId =>
      text().nullable().references(UsersTable, #id, initiallyDeferred: true)();
  BoolColumn get isTemplate => boolean().withDefault(const Constant(false))();
}
