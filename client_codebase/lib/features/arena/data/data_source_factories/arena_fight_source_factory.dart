import 'package:scope/features/arena/data/mappers/arena_fight_mapper.dart';
import 'package:scope/features/arena/domain/models/arena_fight.dart';
import 'package:scope_core/layers/data/local/daos/arena/arena_fight_dao.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/data_sources/local_db_data_source.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/arena/arena_fights_table.dart';

class ArenaFightSourceFactory {
  static String dataSourceKey = 'arena_fight';

  static LocalDbDataSource<ArenaFight, ArenaFightsTableData> createSource(
    ArenaFightDao arenaFightDao,
  ) {
    return LocalDbDataSource<ArenaFight, ArenaFightsTableData>(
      localSourceDao:
          arenaFightDao as BaseDao<ArenaFightsTable, ArenaFightsTableData>,
      toEntity: ArenaFightMapper.toEntity,
      toDomain: ArenaFightMapper.toDomain,
      decryptFunction: (value) async => value,
      encryptFunction: (value) async => value,
      entityName: 'arena_fight',
    );
  }
}
