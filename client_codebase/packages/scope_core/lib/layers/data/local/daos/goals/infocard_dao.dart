import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/base_table.dart';
import 'package:scope_core/layers/data/local/tables/goals/infocards_table.dart';
import 'package:scope_core/utils/mockable_date.dart';

part 'infocard_dao.g.dart';

@DriftAccessor(tables: [InfocardsTable])
@lazySingleton
class InfocardDao extends BaseDao<InfocardsTable, InfocardsTableData>
    with _$InfocardDaoMixin {
  InfocardDao(AppDatabase db) : super(db, db.infocardsTable);

  Future<void> softDeleteByGoalIds(List<String> goalIds) async {
    if (goalIds.isEmpty) return;
    await (update(table)
          ..where((tbl) => tbl.goalId.isIn(goalIds))
          ..where((tbl) => tbl.isDeleted.equals(false)))
        .write(
          RawValuesInsertable<InfocardsTableData>({
            BaseTable.isDeletedColumnKey: const Variable(true),
            BaseTable.needsSyncColumnKey: const Variable(true),
            BaseTable.updatedAtColumnKey: Variable(MockableDate.utcNow()),
          }),
        );
  }
}
