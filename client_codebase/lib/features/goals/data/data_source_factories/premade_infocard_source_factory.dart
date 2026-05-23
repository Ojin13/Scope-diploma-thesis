import 'package:scope/app/di/injectable.dart';
import 'package:scope/features/goals/data/mappers/premade_infocard_mapper.dart';
import 'package:scope/features/goals/domain/models/premade_infocard.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/daos/goals/premade_infocard_dao.dart';
import 'package:scope_core/layers/data/local/data_sources/local_db_data_source.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/goals/premade_infocards_table.dart';
import 'package:scope_core/services/encryption_service.dart';

class PremadeInfocardSourceFactory {
  static String dataSourceKey = 'premade_infocard';

  static LocalDbDataSource<PremadeInfocard, PremadeInfocardsTableData>
  createSource(
    PremadeInfocardDao premadeInfocardDao,
  ) {
    return LocalDbDataSource<PremadeInfocard, PremadeInfocardsTableData>(
      localSourceDao:
          premadeInfocardDao
              as BaseDao<PremadeInfocardsTable, PremadeInfocardsTableData>,
      toEntity: PremadeInfocardMapper.toEntity,
      toDomain: PremadeInfocardMapper.toDomain,
      decryptFunction: getIt<EncryptionService>().decrypt,
      encryptFunction: getIt<EncryptionService>().encrypt,
      entityName: 'premade_infocard',
    );
  }
}
