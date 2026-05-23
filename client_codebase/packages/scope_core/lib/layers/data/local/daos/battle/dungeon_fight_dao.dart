import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/battle/dungeon_fights_table.dart';

part 'dungeon_fight_dao.g.dart';

@DriftAccessor(tables: [DungeonFightsTable])
@lazySingleton
class DungeonFightDao
    extends BaseDao<DungeonFightsTable, DungeonFightsTableData>
    with _$DungeonFightDaoMixin {
  DungeonFightDao(AppDatabase db) : super(db, db.dungeonFightsTable);

  Stream<List<DungeonFightsTableData>> watchByDungeonId(String dungeonId) {
    return (select(dungeonFightsTable)
          ..where((t) => t.dungeonId.equals(dungeonId))
          ..where((t) => t.isDeleted.equals(false))
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .watch();
  }

  Future<DungeonFightsTableData?> getByDungeonId(String dungeonId) {
    return (select(dungeonFightsTable)
          ..where((t) => t.dungeonId.equals(dungeonId))
          ..where((t) => t.isDeleted.equals(false)))
        .getSingleOrNull();
  }
}
