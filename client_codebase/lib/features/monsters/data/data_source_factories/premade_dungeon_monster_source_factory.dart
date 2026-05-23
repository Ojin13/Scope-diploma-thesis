import 'package:scope/app/di/injectable.dart';
import 'package:scope/features/monsters/data/mappers/premade_dungeon_monster_mapper.dart';
import 'package:scope/features/monsters/domain/models/premade_dungeon_monster.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/daos/monsters/premade_dungeon_monster_dao.dart';
import 'package:scope_core/layers/data/local/data_sources/local_db_data_source.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/monsters/premade_dungeon_monsters_table.dart';
import 'package:scope_core/services/encryption_service.dart';

class PremadeDungeonMonsterSourceFactory {
  static String dataSourceKey = 'premade_dungeon_monster';

  static LocalDbDataSource<
    PremadeDungeonMonster,
    PremadeDungeonMonstersTableData
  >
  createSource(
    PremadeDungeonMonsterDao dao,
  ) {
    return LocalDbDataSource<
      PremadeDungeonMonster,
      PremadeDungeonMonstersTableData
    >(
      localSourceDao:
          dao
              as BaseDao<
                PremadeDungeonMonstersTable,
                PremadeDungeonMonstersTableData
              >,
      toEntity: PremadeDungeonMonsterMapper.toEntity,
      toDomain: PremadeDungeonMonsterMapper.toDomain,
      decryptFunction: getIt<EncryptionService>().decrypt,
      encryptFunction: getIt<EncryptionService>().encrypt,
      entityName: 'premade_dungeon_monster',
    );
  }
}
