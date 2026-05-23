import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/monsters/premade_dungeons_table.dart';

part 'premade_dungeon_dao.g.dart';

@DriftAccessor(tables: [PremadeDungeonsTable])
@lazySingleton
class PremadeDungeonDao
    extends BaseDao<PremadeDungeonsTable, PremadeDungeonsTableData>
    with _$PremadeDungeonDaoMixin {
  PremadeDungeonDao(AppDatabase db) : super(db, db.premadeDungeonsTable);
}
