import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/goals/premade_goals_table.dart';

part 'premade_goal_dao.g.dart';

@DriftAccessor(tables: [PremadeGoalsTable])
@lazySingleton
class PremadeGoalDao extends BaseDao<PremadeGoalsTable, PremadeGoalsTableData>
    with _$PremadeGoalDaoMixin {
  PremadeGoalDao(AppDatabase db) : super(db, db.premadeGoalsTable);
}
