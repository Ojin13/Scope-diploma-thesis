import 'package:scope/features/adventure_board/data/mappers/adventure_quest_monster_mapper.dart';
import 'package:scope/features/adventure_board/domain/models/adventure_quest_monster.dart';
import 'package:scope_core/layers/data/local/daos/adventure_board/adventure_quest_monster_dao.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/data_sources/local_db_data_source.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/adventure_board/adventure_quest_monsters_table.dart';

class AdventureQuestMonsterSourceFactory {
  static String dataSourceKey = 'adventure_quest_monster';

  static LocalDbDataSource<
    AdventureQuestMonster,
    AdventureQuestMonstersTableData
  >
  createSource(AdventureQuestMonsterDao adventureQuestMonsterDao) {
    return LocalDbDataSource<
      AdventureQuestMonster,
      AdventureQuestMonstersTableData
    >(
      localSourceDao:
          adventureQuestMonsterDao
              as BaseDao<
                AdventureQuestMonstersTable,
                AdventureQuestMonstersTableData
              >,
      toEntity: AdventureQuestMonsterMapper.toEntity,
      toDomain: AdventureQuestMonsterMapper.toDomain,
      decryptFunction: (value) async => value,
      encryptFunction: (value) async => value,
      entityName: 'adventure_quest_monster',
    );
  }
}
