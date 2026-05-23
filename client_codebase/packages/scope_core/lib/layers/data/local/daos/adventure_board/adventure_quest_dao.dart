import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/adventure_board/adventure_quests_table.dart';

part 'adventure_quest_dao.g.dart';

@DriftAccessor(tables: [AdventureQuestsTable])
@lazySingleton
class AdventureQuestDao
    extends BaseDao<AdventureQuestsTable, AdventureQuestsTableData>
    with _$AdventureQuestDaoMixin {
  AdventureQuestDao(AppDatabase db) : super(db, db.adventureQuestsTable);
}
