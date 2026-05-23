import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/monsters/premade_dungeon_encounters_table.dart';

part 'premade_dungeon_encounter_dao.g.dart';

@DriftAccessor(tables: [PremadeDungeonEncountersTable])
@lazySingleton
class PremadeDungeonEncounterDao
    extends
        BaseDao<
          PremadeDungeonEncountersTable,
          PremadeDungeonEncountersTableData
        >
    with _$PremadeDungeonEncounterDaoMixin {
  PremadeDungeonEncounterDao(AppDatabase db)
    : super(db, db.premadeDungeonEncountersTable);

  Future<List<PremadeDungeonEncountersTableData>> getByDungeonIdSync(
    String dungeonId,
  ) {
    return (select(premadeDungeonEncountersTable)
          ..where((t) => t.premadeDungeonId.equals(dungeonId))
          ..where((t) => t.isDeleted.equals(false))
          ..orderBy([(t) => OrderingTerm.asc(t.sortOrder)]))
        .get();
  }
}
