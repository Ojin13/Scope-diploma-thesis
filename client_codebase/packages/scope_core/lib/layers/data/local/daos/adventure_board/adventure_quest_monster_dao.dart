import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/adventure_board/adventure_quest_monsters_table.dart';
import 'package:scope_core/layers/data/local/tables/base_table.dart';
import 'package:scope_core/utils/mockable_date.dart';

part 'adventure_quest_monster_dao.g.dart';

@DriftAccessor(tables: [AdventureQuestMonstersTable])
@lazySingleton
class AdventureQuestMonsterDao
    extends
        BaseDao<AdventureQuestMonstersTable, AdventureQuestMonstersTableData>
    with _$AdventureQuestMonsterDaoMixin {
  AdventureQuestMonsterDao(AppDatabase db)
    : super(db, db.adventureQuestMonstersTable);

  Future<List<AdventureQuestMonstersTableData>> getByQuestIdSync(
    String questId,
  ) {
    return (select(adventureQuestMonstersTable)
          ..where((t) => t.adventureQuestId.equals(questId))
          ..where((t) => t.isDeleted.equals(false))
          ..orderBy([(t) => OrderingTerm.asc(t.position)]))
        .get();
  }

  Future<void> softDeleteByQuestId(String questId) async {
    await (update(adventureQuestMonstersTable)
          ..where((t) => t.adventureQuestId.equals(questId))
          ..where((t) => t.isDeleted.equals(false)))
        .write(
          RawValuesInsertable<AdventureQuestMonstersTableData>({
            BaseTable.isDeletedColumnKey: const Variable(true),
            BaseTable.needsSyncColumnKey: const Variable(true),
            BaseTable.updatedAtColumnKey: Variable(MockableDate.utcNow()),
          }),
        );
  }
}
