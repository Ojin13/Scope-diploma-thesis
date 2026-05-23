import 'package:injectable/injectable.dart';
import 'package:scope/features/battle/data/data_source_factories/dungeon_fight_source_factory.dart';
import 'package:scope/features/battle/data/mappers/dungeon_fight_mapper.dart';
import 'package:scope/features/battle/domain/models/dungeon_fight.dart';
import 'package:scope/features/battle/domain/repository/dungeon_fight_repository.dart';
import 'package:scope_core/layers/data/local/daos/battle/dungeon_fight_dao.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/repository/multi_source_repository.dart';
import 'package:scope_core/utils/result.dart';

@LazySingleton(as: DungeonFightRepository)
class DungeonFightRepositoryImpl
    extends MultiSourceRepository<DungeonFight, DungeonFightsTableData>
    implements DungeonFightRepository {
  DungeonFightRepositoryImpl(DungeonFightDao dungeonFightDao)
    : _dungeonFightDao = dungeonFightDao,
      super(
        localDbDataSource: DungeonFightSourceFactory.createSource(
          dungeonFightDao,
        ),
      );

  final DungeonFightDao _dungeonFightDao;

  @override
  Result<Stream<List<DungeonFight>>> watchByDungeonId(String dungeonId) {
    try {
      final stream = _dungeonFightDao
          .watchByDungeonId(dungeonId)
          .map((entities) => entities.map((e) => e.toDomain()).toList());
      return Success(stream);
    } on Exception catch (e) {
      return Failure(e.toString());
    }
  }

  @override
  Future<Result<DungeonFight?>> getByDungeonId(String dungeonId) async {
    try {
      final entity = await _dungeonFightDao.getByDungeonId(dungeonId);
      return Success(entity?.toDomain());
    } on Exception catch (e) {
      return Failure(e.toString());
    }
  }
}
