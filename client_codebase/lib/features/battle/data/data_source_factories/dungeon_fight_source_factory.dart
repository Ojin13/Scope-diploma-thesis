import 'package:scope/features/battle/data/mappers/dungeon_fight_mapper.dart';
import 'package:scope/features/battle/domain/models/dungeon_fight.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/daos/battle/dungeon_fight_dao.dart';
import 'package:scope_core/layers/data/local/data_sources/local_db_data_source.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/battle/dungeon_fights_table.dart';

class DungeonFightSourceFactory {
  static String dataSourceKey = 'dungeon_fight';

  static LocalDbDataSource<DungeonFight, DungeonFightsTableData> createSource(
    DungeonFightDao dungeonFightDao,
  ) {
    return LocalDbDataSource<DungeonFight, DungeonFightsTableData>(
      localSourceDao:
          dungeonFightDao
              as BaseDao<DungeonFightsTable, DungeonFightsTableData>,
      toEntity: DungeonFightMapper.toEntity,
      toDomain: DungeonFightMapper.toDomain,
      decryptFunction: (value) async => value,
      encryptFunction: (value) async => value,
      entityName: 'dungeon_fight',
    );
  }
}
