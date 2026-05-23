import 'package:drift/drift.dart';
import 'package:scope_core/layers/data/local/tables/base_table.dart';
import 'package:scope_core/layers/data/local/tables/habits/habits_table.dart';
import 'package:scope_core/layers/data/local/tables/soldiers/soldier_class_type.dart';
import 'package:scope_core/layers/data/local/tables/users/users_table.dart';

class SoldiersTable extends BaseTable {
  TextColumn get userId =>
      text().references(UsersTable, #id, initiallyDeferred: true)();
  TextColumn get habitId =>
      text().references(HabitsTable, #id, initiallyDeferred: true)();
  TextColumn get name => text()();
  TextColumn get soldierClass => textEnum<SoldierClassType>()();
  IntColumn get armor => integer()();
  IntColumn get strength => integer()();
  IntColumn get intelligence => integer()();
  IntColumn get speed => integer()();
  IntColumn get luck => integer()();
  IntColumn get vitality => integer()();
}
