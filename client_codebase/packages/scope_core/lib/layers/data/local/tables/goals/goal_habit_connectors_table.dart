import 'package:drift/drift.dart';
import 'package:scope_core/layers/data/local/tables/base_table.dart';
import 'package:scope_core/layers/data/local/tables/goals/goals_table.dart';
import 'package:scope_core/layers/data/local/tables/habits/habits_table.dart';
import 'package:scope_core/layers/data/local/tables/users/users_table.dart';

class GoalHabitConnectorsTable extends BaseTable {
  TextColumn get goalId =>
      text().references(GoalsTable, #id, initiallyDeferred: true)();
  TextColumn get habitId =>
      text().references(HabitsTable, #id, initiallyDeferred: true)();
  TextColumn get userId =>
      text().references(UsersTable, #id, initiallyDeferred: true)();

  @override
  List<Set<Column>> get uniqueKeys => [
    {goalId, habitId},
  ];
}
