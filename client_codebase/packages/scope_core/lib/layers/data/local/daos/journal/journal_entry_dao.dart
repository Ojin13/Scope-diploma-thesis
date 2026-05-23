import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/base_table.dart';
import 'package:scope_core/layers/data/local/tables/journal/journal_entries_table.dart';
import 'package:scope_core/layers/data/local/tables/journal/journal_entry_purpose.dart';
import 'package:scope_core/utils/mockable_date.dart';

part 'journal_entry_dao.g.dart';

@DriftAccessor(tables: [JournalEntriesTable])
@lazySingleton
class JournalEntryDao
    extends BaseDao<JournalEntriesTable, JournalEntriesTableData>
    with _$JournalEntryDaoMixin {
  JournalEntryDao(AppDatabase db) : super(db, db.journalEntriesTable);

  Future<bool> existsWithPurpose({
    required String timePeriodId,
    required JournalEntryPurpose purpose,
    required String userId,
  }) async {
    final query = select(table)
      ..where((tbl) => tbl.timePeriodId.equals(timePeriodId))
      ..where((tbl) => tbl.purpose.equals(purpose.name))
      ..where((tbl) => tbl.userId.equals(userId))
      ..where((tbl) => tbl.isDeleted.equals(false))
      ..limit(1);
    final result = await query.get();
    return result.isNotEmpty;
  }

  // Unlinks entries from deleted goals by nulling their goalId. The
  // entries themselves stay around.
  Future<int> clearGoalIdForGoals(List<String> goalIds) async {
    return (update(table)
          ..where((tbl) => tbl.goalId.isIn(goalIds))
          ..where((tbl) => tbl.isDeleted.equals(false)))
        .write(
          RawValuesInsertable<JournalEntriesTableData>({
            JournalEntriesTable.goalIdColumnKey: const Variable(null),
            BaseTable.needsSyncColumnKey: const Variable(true),
            BaseTable.updatedAtColumnKey: Variable(MockableDate.utcNow()),
          }),
        );
  }
}
