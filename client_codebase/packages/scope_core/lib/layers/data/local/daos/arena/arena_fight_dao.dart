import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/arena/arena_fights_table.dart';

part 'arena_fight_dao.g.dart';

@DriftAccessor(tables: [ArenaFightsTable])
@lazySingleton
class ArenaFightDao extends BaseDao<ArenaFightsTable, ArenaFightsTableData>
    with _$ArenaFightDaoMixin {
  ArenaFightDao(AppDatabase db) : super(db, db.arenaFightsTable);
}
