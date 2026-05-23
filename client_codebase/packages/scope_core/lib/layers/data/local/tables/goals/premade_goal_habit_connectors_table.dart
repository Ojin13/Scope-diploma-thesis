import 'package:drift/drift.dart';
import 'package:scope_core/layers/data/local/tables/base_table.dart';
import 'package:scope_core/layers/data/local/tables/goals/premade_goals_table.dart';
import 'package:scope_core/layers/data/local/tables/habits/premade_habits_table.dart';

class PremadeGoalHabitConnectorsTable extends BaseTable {
  TextColumn get premadeGoalId =>
      text().references(PremadeGoalsTable, #id, initiallyDeferred: true)();
  TextColumn get premadeHabitId =>
      text().references(PremadeHabitsTable, #id, initiallyDeferred: true)();

  @override
  List<Set<Column>> get uniqueKeys => [
    {premadeGoalId, premadeHabitId},
  ];
}
