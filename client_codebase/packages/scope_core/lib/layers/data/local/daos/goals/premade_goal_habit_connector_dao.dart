import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/goals/premade_goal_habit_connectors_table.dart';

part 'premade_goal_habit_connector_dao.g.dart';

@DriftAccessor(tables: [PremadeGoalHabitConnectorsTable])
@lazySingleton
class PremadeGoalHabitConnectorDao
    extends
        BaseDao<
          PremadeGoalHabitConnectorsTable,
          PremadeGoalHabitConnectorsTableData
        >
    with _$PremadeGoalHabitConnectorDaoMixin {
  PremadeGoalHabitConnectorDao(AppDatabase db)
    : super(db, db.premadeGoalHabitConnectorsTable);

  Stream<List<PremadeGoalHabitConnectorsTableData>> getByPremadeGoalId(
    String premadeGoalId,
  ) {
    return (select(premadeGoalHabitConnectorsTable)
          ..where((t) => t.premadeGoalId.equals(premadeGoalId))
          ..where((t) => t.isDeleted.equals(false)))
        .watch();
  }
}
