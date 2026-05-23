import 'package:scope/app/di/injectable.dart';
import 'package:scope/features/monsters/data/mappers/premade_dungeon_mapper.dart';
import 'package:scope/features/monsters/domain/models/premade_dungeon.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/daos/monsters/premade_dungeon_dao.dart';
import 'package:scope_core/layers/data/local/data_sources/local_db_data_source.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/monsters/premade_dungeons_table.dart';
import 'package:scope_core/services/encryption_service.dart';

class PremadeDungeonSourceFactory {
  static String dataSourceKey = 'premade_dungeon';

  static LocalDbDataSource<PremadeDungeon, PremadeDungeonsTableData>
  createSource(
    PremadeDungeonDao premadeDungeonDao,
  ) {
    return LocalDbDataSource<PremadeDungeon, PremadeDungeonsTableData>(
      localSourceDao:
          premadeDungeonDao
              as BaseDao<PremadeDungeonsTable, PremadeDungeonsTableData>,
      toEntity: PremadeDungeonMapper.toEntity,
      toDomain: PremadeDungeonMapper.toDomain,
      decryptFunction: getIt<EncryptionService>().decrypt,
      encryptFunction: getIt<EncryptionService>().encrypt,
      entityName: 'premade_dungeon',
    );
  }
}
