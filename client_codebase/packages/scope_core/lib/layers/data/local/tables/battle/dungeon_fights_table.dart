import 'package:drift/drift.dart';
import 'package:scope_core/layers/data/local/tables/base_table.dart';
import 'package:scope_core/layers/data/local/tables/monsters/premade_dungeons_table.dart';
import 'package:scope_core/layers/data/local/tables/users/users_table.dart';

class DungeonFightsTable extends BaseTable {
  TextColumn get dungeonId => text().references(
    PremadeDungeonsTable,
    #id,
    initiallyDeferred: true,
  )();
  BoolColumn get isVictory => boolean().withDefault(const Constant(false))();
  IntColumn get numberOfAttempts => integer().withDefault(const Constant(0))();

  // Owner of this fight record
  TextColumn get userId =>
      text().references(UsersTable, #id, initiallyDeferred: true)();
}
