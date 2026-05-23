import 'package:scope/app/di/injectable.dart';
import 'package:scope/features/goals/data/mappers/infocard_mapper.dart';
import 'package:scope/features/goals/domain/models/infocard.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/daos/goals/infocard_dao.dart';
import 'package:scope_core/layers/data/local/data_sources/local_db_data_source.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/goals/infocards_table.dart';
import 'package:scope_core/services/encryption_service.dart';

class InfocardSourceFactory {
  static String dataSourceKey = 'infocard';

  static LocalDbDataSource<Infocard, InfocardsTableData> createSource(
    InfocardDao infocardDao,
  ) {
    return LocalDbDataSource<Infocard, InfocardsTableData>(
      localSourceDao:
          infocardDao as BaseDao<InfocardsTable, InfocardsTableData>,
      toEntity: InfocardMapper.toEntity,
      toDomain: InfocardMapper.toDomain,
      decryptFunction: getIt<EncryptionService>().decrypt,
      encryptFunction: getIt<EncryptionService>().encrypt,
      entityName: 'infocard',
    );
  }
}
