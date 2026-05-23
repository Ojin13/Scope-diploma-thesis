import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/monsters/premade_dungeon_monsters_table.dart';

part 'premade_dungeon_monster_dao.g.dart';

@DriftAccessor(tables: [PremadeDungeonMonstersTable])
@lazySingleton
class PremadeDungeonMonsterDao
    extends
        BaseDao<PremadeDungeonMonstersTable, PremadeDungeonMonstersTableData>
    with _$PremadeDungeonMonsterDaoMixin {
  PremadeDungeonMonsterDao(AppDatabase db)
    : super(db, db.premadeDungeonMonstersTable);

  Future<List<PremadeDungeonMonstersTableData>> getByEncounterIdSync(
    String encounterId,
  ) {
    return (select(premadeDungeonMonstersTable)
          ..where((t) => t.premadeDungeonEncounterId.equals(encounterId))
          ..where((t) => t.isDeleted.equals(false))
          ..orderBy([(t) => OrderingTerm.asc(t.position)]))
        .get();
  }
}
