import 'package:injectable/injectable.dart';
import 'package:scope/features/monsters/data/data_source_factories/premade_monster_source_factory.dart';
import 'package:scope/features/monsters/domain/models/premade_monster.dart';
import 'package:scope/features/monsters/domain/repository/premade_monster_repository.dart';
import 'package:scope_core/layers/data/local/daos/monsters/premade_monster_dao.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/repository/multi_source_repository.dart';

@LazySingleton(as: PremadeMonsterRepository)
class PremadeMonsterRepositoryImpl
    extends MultiSourceRepository<PremadeMonster, PremadeMonstersTableData>
    implements PremadeMonsterRepository {
  PremadeMonsterRepositoryImpl(
    PremadeMonsterDao premadeMonsterDao,
  ) : super(
        localDbDataSource: PremadeMonsterSourceFactory.createSource(
          premadeMonsterDao,
        ),
      );
}
