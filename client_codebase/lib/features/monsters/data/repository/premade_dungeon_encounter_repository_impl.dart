import 'package:injectable/injectable.dart';
import 'package:scope/features/monsters/data/data_source_factories/premade_dungeon_encounter_source_factory.dart';
import 'package:scope/features/monsters/data/mappers/premade_dungeon_encounter_mapper.dart';
import 'package:scope/features/monsters/domain/models/premade_dungeon_encounter.dart';
import 'package:scope/features/monsters/domain/repository/premade_dungeon_encounter_repository.dart';
import 'package:scope_core/layers/data/local/daos/monsters/premade_dungeon_encounter_dao.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/repository/multi_source_repository.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/result.dart';

@LazySingleton(as: PremadeDungeonEncounterRepository)
class PremadeDungeonEncounterRepositoryImpl
    extends
        MultiSourceRepository<
          PremadeDungeonEncounter,
          PremadeDungeonEncountersTableData
        >
    implements PremadeDungeonEncounterRepository {
  PremadeDungeonEncounterRepositoryImpl(
    PremadeDungeonEncounterDao premadeDungeonEncounterDao,
  ) : _dao = premadeDungeonEncounterDao,
      super(
        localDbDataSource: PremadeDungeonEncounterSourceFactory.createSource(
          premadeDungeonEncounterDao,
        ),
      );

  final PremadeDungeonEncounterDao _dao;

  @override
  Future<Result<List<PremadeDungeonEncounter>>> getByDungeonId(
    String dungeonId,
  ) async {
    try {
      final entities = await _dao.getByDungeonIdSync(dungeonId);
      final domainModels = entities.map((e) => e.toDomain()).toList();
      return Success(domainModels);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to get dungeon encounters by dungeon ID';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
