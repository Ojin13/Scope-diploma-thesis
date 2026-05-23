import 'package:drift/drift.dart';
import 'package:scope_core/layers/data/local/tables/adventure_board/adventure_quests_table.dart';
import 'package:scope_core/layers/data/local/tables/base_table.dart';
import 'package:scope_core/layers/data/local/tables/monsters/premade_monsters_table.dart';
import 'package:scope_core/layers/data/local/tables/users/users_table.dart';

class AdventureQuestMonstersTable extends BaseTable {
  TextColumn get adventureQuestId => text().references(
    AdventureQuestsTable,
    #id,
    initiallyDeferred: true,
  )();

  TextColumn get premadeMonsterId => text().references(
    PremadeMonstersTable,
    #id,
    initiallyDeferred: true,
  )();

  TextColumn get userId =>
      text().references(UsersTable, #id, initiallyDeferred: true)();

  IntColumn get level => integer()();

  IntColumn get position => integer()();

  RealColumn get powerScalar => real().withDefault(const Constant(1))();

  BoolColumn get isBoss => boolean().withDefault(const Constant(false))();

  @override
  List<Set<Column>> get uniqueKeys => [
    {adventureQuestId, position},
  ];
}
