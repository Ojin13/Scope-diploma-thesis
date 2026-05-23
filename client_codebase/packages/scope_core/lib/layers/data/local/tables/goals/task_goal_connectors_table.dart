import 'package:drift/drift.dart';
import 'package:scope_core/layers/data/local/tables/base_table.dart';
import 'package:scope_core/layers/data/local/tables/goals/goals_table.dart';
import 'package:scope_core/layers/data/local/tables/tasks/task_table.dart';
import 'package:scope_core/layers/data/local/tables/users/users_table.dart';

class TaskGoalConnectorsTable extends BaseTable {
  TextColumn get goalId =>
      text().references(GoalsTable, #id, initiallyDeferred: true)();
  TextColumn get taskId =>
      text().references(TasksTable, #id, initiallyDeferred: true)();
  TextColumn get userId =>
      text().references(UsersTable, #id, initiallyDeferred: true)();

  @override
  List<Set<Column>> get uniqueKeys => [
    {goalId, taskId},
  ];
}
