import 'package:drift/drift.dart';
import 'package:scope_core/layers/data/local/tables/base_table.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_units_table.dart';
import 'package:scope_core/layers/data/local/tables/habits/premade_habits_table.dart';

class HabitCompletionProjectionsTable extends BaseTable {
  IntColumn get projectionValue => integer()();
  TextColumn get projectionDescription => text()();
  TextColumn get timePeriod => textEnum<ProjectionTimePeriod>()();
  TextColumn get variant => textEnum<ProjectionVariant>()();
  TextColumn get unitId =>
      text().references(HabitUnitsTable, #id, initiallyDeferred: true)();
  TextColumn get premadeHabitId =>
      text().references(PremadeHabitsTable, #id, initiallyDeferred: true)();
}

enum ProjectionTimePeriod { month, sixMonths, year, fiveYears, tenYears }

enum ProjectionVariant { weak, ideal, overkill }
