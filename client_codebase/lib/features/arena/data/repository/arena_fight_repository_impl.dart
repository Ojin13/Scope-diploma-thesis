import 'package:injectable/injectable.dart';
import 'package:scope/features/arena/data/data_source_factories/arena_fight_source_factory.dart';
import 'package:scope/features/arena/domain/models/arena_fight.dart';
import 'package:scope/features/arena/domain/repository/arena_fight_repository.dart';
import 'package:scope_core/layers/data/local/daos/arena/arena_fight_dao.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/repository/multi_source_repository.dart';

@LazySingleton(as: ArenaFightRepository)
class ArenaFightRepositoryImpl
    extends MultiSourceRepository<ArenaFight, ArenaFightsTableData>
    implements ArenaFightRepository {
  ArenaFightRepositoryImpl(ArenaFightDao arenaFightDao)
    : _dao = arenaFightDao,
      super(
        localDbDataSource: ArenaFightSourceFactory.createSource(
          arenaFightDao,
        ),
      );

  final ArenaFightDao _dao;

  @override
  Future<int> hardDeleteOlderThan(DateTime cutoff) =>
      _dao.hardDeleteOlderThan(cutoff);
}
