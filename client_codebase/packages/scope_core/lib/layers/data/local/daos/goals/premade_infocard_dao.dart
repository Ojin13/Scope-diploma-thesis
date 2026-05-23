import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/goals/premade_infocards_table.dart';

part 'premade_infocard_dao.g.dart';

@DriftAccessor(tables: [PremadeInfocardsTable])
@lazySingleton
class PremadeInfocardDao
    extends BaseDao<PremadeInfocardsTable, PremadeInfocardsTableData>
    with _$PremadeInfocardDaoMixin {
  PremadeInfocardDao(AppDatabase db) : super(db, db.premadeInfocardsTable);

  Stream<List<PremadeInfocardsTableData>> getByPremadeGoalId(
    String premadeGoalId,
  ) {
    return (select(table)
          ..where((tbl) => tbl.premadeGoalId.equals(premadeGoalId))
          ..where((tbl) => tbl.isDeleted.equals(false)))
        .watch();
  }
}
