import 'package:scope/app/di/injectable.dart';
import 'package:scope/features/soldiers/data/mappers/soldier_mapper.dart';
import 'package:scope/features/soldiers/domain/models/soldier.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/daos/soldiers/soldier_dao.dart';
import 'package:scope_core/layers/data/local/data_sources/local_db_data_source.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/soldiers/soldiers_table.dart';
import 'package:scope_core/services/encryption_service.dart';

class SoldierSourceFactory {
  static String dataSourceKey = 'soldier';

  static LocalDbDataSource<Soldier, SoldiersTableData> createSource(
    SoldierDao soldierDao,
  ) {
    return LocalDbDataSource<Soldier, SoldiersTableData>(
      localSourceDao: soldierDao as BaseDao<SoldiersTable, SoldiersTableData>,
      toEntity: SoldierMapper.toEntity,
      toDomain: SoldierMapper.toDomain,
      decryptFunction: getIt<EncryptionService>().decrypt,
      encryptFunction: getIt<EncryptionService>().encrypt,
      entityName: 'soldier',
    );
  }
}
