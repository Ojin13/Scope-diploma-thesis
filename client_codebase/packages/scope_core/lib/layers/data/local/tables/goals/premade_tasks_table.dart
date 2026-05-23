import 'package:drift/drift.dart';
import 'package:scope_core/layers/data/local/tables/base_table.dart';
import 'package:scope_core/layers/data/local/tables/goals/premade_goals_table.dart';

class PremadeTasksTable extends BaseTable {
  TextColumn get name => text()();
  TextColumn get description => text()();
  TextColumn get premadeGoalId =>
      text().references(PremadeGoalsTable, #id, initiallyDeferred: true)();
  TextColumn get parentPremadeTaskId => text().nullable().references(
    PremadeTasksTable,
    #id,
    initiallyDeferred: true,
  )();

  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
}
