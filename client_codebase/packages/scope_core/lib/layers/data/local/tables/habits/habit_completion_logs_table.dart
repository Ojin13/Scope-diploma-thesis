import 'package:drift/drift.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_base_table.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_intervals_table.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_units_table.dart';
import 'package:scope_core/layers/data/local/tables/users/users_table.dart';

class HabitCompletionLogsTable extends HabitBaseTable {
  DateTimeColumn get logTime => dateTime().withDefault(currentDateAndTime)();
  RealColumn get logValue => real()();
  TextColumn get logNote => text().nullable()();
  IntColumn get gainedExperience => integer()();
  IntColumn get gainedStrength =>
      integer().nullable().withDefault(const Constant(null))();
  IntColumn get gainedIntelligence =>
      integer().nullable().withDefault(const Constant(null))();
  IntColumn get gainedSocial =>
      integer().nullable().withDefault(const Constant(null))();
  IntColumn get gainedVitality =>
      integer().nullable().withDefault(const Constant(null))();
  IntColumn get gainedClarity =>
      integer().nullable().withDefault(const Constant(null))();
  IntColumn get gainedCharisma =>
      integer().nullable().withDefault(const Constant(null))();
  IntColumn get gainedWillpower =>
      integer().nullable().withDefault(const Constant(null))();
  IntColumn get logPrice => integer().withDefault(const Constant(0))();
  BoolColumn get wonTimerBattle =>
      boolean().withDefault(const Constant(false))();
  TextColumn get unitId =>
      text().references(HabitUnitsTable, #id, initiallyDeferred: true)();
  TextColumn get intervalId =>
      text().references(HabitIntervalsTable, #id, initiallyDeferred: true)();
  TextColumn get userId =>
      text().references(UsersTable, #id, initiallyDeferred: true)();
}
