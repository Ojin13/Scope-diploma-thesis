import 'package:scope/app/di/injectable.dart';
import 'package:scope/features/monsters/data/mappers/premade_monster_mapper.dart';
import 'package:scope/features/monsters/domain/models/premade_monster.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/daos/monsters/premade_monster_dao.dart';
import 'package:scope_core/layers/data/local/data_sources/local_db_data_source.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/monsters/premade_monsters_table.dart';
import 'package:scope_core/services/encryption_service.dart';

class PremadeMonsterSourceFactory {
  static String dataSourceKey = 'premade_monster';

  static LocalDbDataSource<PremadeMonster, PremadeMonstersTableData>
  createSource(
    PremadeMonsterDao premadeMonsterDao,
  ) {
    return LocalDbDataSource<PremadeMonster, PremadeMonstersTableData>(
      localSourceDao:
          premadeMonsterDao
              as BaseDao<PremadeMonstersTable, PremadeMonstersTableData>,
      toEntity: PremadeMonsterMapper.toEntity,
      toDomain: PremadeMonsterMapper.toDomain,
      decryptFunction: getIt<EncryptionService>().decrypt,
      encryptFunction: getIt<EncryptionService>().encrypt,
      entityName: 'premade_monster',
    );
  }
}
