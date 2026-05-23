import 'package:injectable/injectable.dart';
import 'package:scope/features/monsters/data/data_source_factories/premade_dungeon_monster_source_factory.dart';
import 'package:scope/features/monsters/data/mappers/premade_dungeon_monster_mapper.dart';
import 'package:scope/features/monsters/domain/models/premade_dungeon_monster.dart';
import 'package:scope/features/monsters/domain/repository/premade_dungeon_monster_repository.dart';
import 'package:scope_core/layers/data/local/daos/monsters/premade_dungeon_monster_dao.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/repository/multi_source_repository.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/result.dart';

@LazySingleton(as: PremadeDungeonMonsterRepository)
class PremadeDungeonMonsterRepositoryImpl
    extends
        MultiSourceRepository<
          PremadeDungeonMonster,
          PremadeDungeonMonstersTableData
        >
    implements PremadeDungeonMonsterRepository {
  PremadeDungeonMonsterRepositoryImpl(
    PremadeDungeonMonsterDao premadeDungeonMonsterDao,
  ) : _dao = premadeDungeonMonsterDao,
      super(
        localDbDataSource: PremadeDungeonMonsterSourceFactory.createSource(
          premadeDungeonMonsterDao,
        ),
      );

  final PremadeDungeonMonsterDao _dao;

  @override
  Future<Result<List<PremadeDungeonMonster>>> getByEncounterId(
    String encounterId,
  ) async {
    try {
      final entities = await _dao.getByEncounterIdSync(encounterId);
      final domainModels = entities.map((e) => e.toDomain()).toList();
      return Success(domainModels);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to get dungeon monsters by encounter ID';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
