import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/monsters/premade_monsters_table.dart';

part 'premade_monster_dao.g.dart';

@DriftAccessor(tables: [PremadeMonstersTable])
@lazySingleton
class PremadeMonsterDao
    extends BaseDao<PremadeMonstersTable, PremadeMonstersTableData>
    with _$PremadeMonsterDaoMixin {
  PremadeMonsterDao(AppDatabase db) : super(db, db.premadeMonstersTable);
}
