import 'package:drift/drift.dart';
import 'package:scope_core/layers/data/local/tables/base_table.dart';
import 'package:scope_core/layers/data/local/tables/users/users_table.dart';

class ArenaFightsTable extends BaseTable {
  TextColumn get userId =>
      text().references(UsersTable, #id, initiallyDeferred: true)();
  TextColumn get opponentId => text()();
  BoolColumn get isVictory => boolean().withDefault(const Constant(false))();
  IntColumn get numberOfTurns => integer().withDefault(const Constant(0))();
}
