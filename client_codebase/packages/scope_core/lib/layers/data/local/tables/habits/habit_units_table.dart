import 'package:drift/drift.dart';
import 'package:scope_core/layers/data/local/tables/base_table.dart';
import 'package:scope_core/layers/data/local/tables/users/users_table.dart';

enum UnitType { weight, time, length, volume, custom, times }

class HabitUnitsTable extends BaseTable {
  TextColumn get name => text()();
  TextColumn get unitType => textEnum<UnitType>()();
  BoolColumn get isGlobal => boolean().withDefault(const Constant(false))();
  BoolColumn get isArchived => boolean().withDefault(const Constant(false))();
  BoolColumn get isTemplate => boolean().withDefault(const Constant(false))();
  TextColumn get userId =>
      text().nullable().references(UsersTable, #id, initiallyDeferred: true)();
  BoolColumn get isClonedFromPremade =>
      boolean().withDefault(const Constant(false))();
}
