import 'package:drift/drift.dart';
import 'package:scope_core/layers/data/local/tables/base_table.dart';
import 'package:scope_core/layers/data/local/tables/goals/goals_table.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/layers/data/local/tables/users/users_table.dart';

class InfocardsTable extends BaseTable {
  TextColumn get name => text()();
  TextColumn get content => text()();
  BoolColumn get isRead => boolean().withDefault(const Constant(false))();
  TextColumn get timePeriodId =>
      text().references(TimePeriodsTable, #id, initiallyDeferred: true)();
  TextColumn get goalId =>
      text().references(GoalsTable, #id, initiallyDeferred: true)();
  TextColumn get userId =>
      text().references(UsersTable, #id, initiallyDeferred: true)();
  TextColumn get imagePath => text().nullable()();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
}
