import 'package:scope/app/di/injectable.dart';
import 'package:scope/features/monsters/data/mappers/premade_dungeon_encounter_mapper.dart';
import 'package:scope/features/monsters/domain/models/premade_dungeon_encounter.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/daos/monsters/premade_dungeon_encounter_dao.dart';
import 'package:scope_core/layers/data/local/data_sources/local_db_data_source.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/monsters/premade_dungeon_encounters_table.dart';
import 'package:scope_core/services/encryption_service.dart';

class PremadeDungeonEncounterSourceFactory {
  static String dataSourceKey = 'premade_dungeon_encounter';

  static LocalDbDataSource<
    PremadeDungeonEncounter,
    PremadeDungeonEncountersTableData
  >
  createSource(
    PremadeDungeonEncounterDao dao,
  ) {
    return LocalDbDataSource<
      PremadeDungeonEncounter,
      PremadeDungeonEncountersTableData
    >(
      localSourceDao:
          dao
              as BaseDao<
                PremadeDungeonEncountersTable,
                PremadeDungeonEncountersTableData
              >,
      toEntity: PremadeDungeonEncounterMapper.toEntity,
      toDomain: PremadeDungeonEncounterMapper.toDomain,
      decryptFunction: getIt<EncryptionService>().decrypt,
      encryptFunction: getIt<EncryptionService>().encrypt,
      entityName: 'premade_dungeon_encounter',
    );
  }
}
