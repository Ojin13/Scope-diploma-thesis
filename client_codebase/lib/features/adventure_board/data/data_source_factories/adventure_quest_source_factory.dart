import 'package:scope/features/adventure_board/data/mappers/adventure_quest_mapper.dart';
import 'package:scope/features/adventure_board/domain/models/adventure_quest.dart';
import 'package:scope_core/layers/data/local/daos/adventure_board/adventure_quest_dao.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/data_sources/local_db_data_source.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/adventure_board/adventure_quests_table.dart';

class AdventureQuestSourceFactory {
  static String dataSourceKey = 'adventure_quest';

  static LocalDbDataSource<AdventureQuest, AdventureQuestsTableData>
  createSource(AdventureQuestDao adventureQuestDao) {
    return LocalDbDataSource<AdventureQuest, AdventureQuestsTableData>(
      localSourceDao:
          adventureQuestDao
              as BaseDao<AdventureQuestsTable, AdventureQuestsTableData>,
      toEntity: AdventureQuestMapper.toEntity,
      toDomain: AdventureQuestMapper.toDomain,
      decryptFunction: (value) async => value,
      encryptFunction: (value) async => value,
      entityName: 'adventure_quest',
    );
  }
}
