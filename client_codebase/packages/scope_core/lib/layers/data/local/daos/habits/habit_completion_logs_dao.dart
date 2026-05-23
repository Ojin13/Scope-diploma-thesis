import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/data/local/daos/habits/habit_base_dao.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/base_table.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_completion_logs_table.dart';
import 'package:scope_core/utils/mockable_date.dart';

part 'habit_completion_logs_dao.g.dart';

@DriftAccessor(tables: [HabitCompletionLogsTable])
@lazySingleton
class HabitCompletionLogsDao
    extends HabitBaseDao<HabitCompletionLogsTable, HabitCompletionLogsTableData>
    with _$HabitCompletionLogsDaoMixin {
  HabitCompletionLogsDao(AppDatabase db)
    : super(db, db.habitCompletionLogsTable);

  // Moves all non-deleted logs from one interval to another.
  Future<void> reassignInterval({
    required String fromIntervalId,
    required String toIntervalId,
  }) async {
    await (update(habitCompletionLogsTable)
          ..where((t) => t.intervalId.equals(fromIntervalId))
          ..where((t) => t.isDeleted.equals(false)))
        .write(
          RawValuesInsertable<HabitCompletionLogsTableData>({
            'interval_id': Variable(toIntervalId),
            BaseTable.needsSyncColumnKey: const Variable(true),
            BaseTable.updatedAtColumnKey: Variable(MockableDate.utcNow()),
          }),
        );
  }
}
