import 'package:drift/drift.dart';
import 'package:scope_core/layers/data/local/tables/base_table.dart';
import 'package:scope_core/layers/data/local/tables/goals/premade_tasks_table.dart';
import 'package:scope_core/layers/data/local/tables/projects/project_table.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/layers/data/local/tables/users/users_table.dart';

enum TaskPriorityType { low, normal, high, critical }

class TasksTable extends BaseTable {
  TextColumn get name => text()();
  TextColumn get description => text()();
  TextColumn get priority => textEnum<TaskPriorityType>().nullable()();
  IntColumn get difficulty => integer().nullable()();
  BoolColumn get isCompleted => boolean().withDefault(const Constant(false))();

  TextColumn get parentTaskId =>
      text().nullable().references(TasksTable, #id, initiallyDeferred: true)();
  TextColumn get timePeriodId =>
      text().references(TimePeriodsTable, #id, initiallyDeferred: true)();
  TextColumn get userId =>
      text().references(UsersTable, #id, initiallyDeferred: true)();

  // Null means the task is in the Personal project. onDelete setNull
  // mirrors the backend DeleteBehavior.SetNull on Task.ProjectId so
  // deleting a project moves its tasks to Personal instead of cascading.
  TextColumn get projectId => text().nullable().references(
    ProjectsTable,
    #id,
    initiallyDeferred: true,
    onDelete: KeyAction.setNull,
  )();

  // Set when the task was cloned from a premade template. Null for
  // custom tasks. onDelete setNull so template removal does not cascade
  // into user data.
  TextColumn get premadeTaskId => text().nullable().references(
    PremadeTasksTable,
    #id,
    initiallyDeferred: true,
    onDelete: KeyAction.setNull,
  )();

  IntColumn get sortOrder => integer().withDefault(const Constant(0))();

  static String isCompletedColumnKey = 'is_completed';
  static String projectIdColumnKey = 'project_id';
  static String timePeriodIdColumnKey = 'time_period_id';
  static String parentTaskIdColumnKey = 'parent_task_id';
  static String premadeTaskIdColumnKey = 'premade_task_id';
}

extension TaskPriorityTypeX on TaskPriorityType {
  int get priorityNumericValue {
    switch (this) {
      case TaskPriorityType.low:
        return 1;
      case TaskPriorityType.normal:
        return 2;
      case TaskPriorityType.high:
        return 3;
      case TaskPriorityType.critical:
        return 4;
    }
  }

  String get displayName {
    switch (this) {
      case TaskPriorityType.low:
        return 'Low';
      case TaskPriorityType.normal:
        return 'Normal';
      case TaskPriorityType.high:
        return 'High';
      case TaskPriorityType.critical:
        return 'Critical';
    }
  }
}
