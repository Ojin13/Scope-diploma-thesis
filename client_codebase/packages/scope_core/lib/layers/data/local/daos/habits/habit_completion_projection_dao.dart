import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_completion_projections_table.dart';

part 'habit_completion_projection_dao.g.dart';

@DriftAccessor(tables: [HabitCompletionProjectionsTable])
@lazySingleton
class HabitCompletionProjectionDao
    extends
        BaseDao<
          HabitCompletionProjectionsTable,
          HabitCompletionProjectionsTableData
        >
    with _$HabitCompletionProjectionDaoMixin {
  HabitCompletionProjectionDao(AppDatabase db)
    : super(db, db.habitCompletionProjectionsTable);
}
