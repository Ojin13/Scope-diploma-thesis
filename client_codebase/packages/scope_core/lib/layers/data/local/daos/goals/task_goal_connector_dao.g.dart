// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task_goal_connector_dao.dart';

// ignore_for_file: type=lint
mixin _$TaskGoalConnectorDaoMixin on DatabaseAccessor<AppDatabase> {
  $TimePeriodsTableTable get timePeriodsTable =>
      attachedDatabase.timePeriodsTable;
  $UsersTableTable get usersTable => attachedDatabase.usersTable;
  $PremadeDungeonsTableTable get premadeDungeonsTable =>
      attachedDatabase.premadeDungeonsTable;
  $PremadeGoalsTableTable get premadeGoalsTable =>
      attachedDatabase.premadeGoalsTable;
  $GoalsTableTable get goalsTable => attachedDatabase.goalsTable;
  $ProjectsTableTable get projectsTable => attachedDatabase.projectsTable;
  $PremadeTasksTableTable get premadeTasksTable =>
      attachedDatabase.premadeTasksTable;
  $TasksTableTable get tasksTable => attachedDatabase.tasksTable;
  $TaskGoalConnectorsTableTable get taskGoalConnectorsTable =>
      attachedDatabase.taskGoalConnectorsTable;
  TaskGoalConnectorDaoManager get managers => TaskGoalConnectorDaoManager(this);
}

class TaskGoalConnectorDaoManager {
  final _$TaskGoalConnectorDaoMixin _db;
  TaskGoalConnectorDaoManager(this._db);
  $$TimePeriodsTableTableTableManager get timePeriodsTable =>
      $$TimePeriodsTableTableTableManager(
        _db.attachedDatabase,
        _db.timePeriodsTable,
      );
  $$UsersTableTableTableManager get usersTable =>
      $$UsersTableTableTableManager(_db.attachedDatabase, _db.usersTable);
  $$PremadeDungeonsTableTableTableManager get premadeDungeonsTable =>
      $$PremadeDungeonsTableTableTableManager(
        _db.attachedDatabase,
        _db.premadeDungeonsTable,
      );
  $$PremadeGoalsTableTableTableManager get premadeGoalsTable =>
      $$PremadeGoalsTableTableTableManager(
        _db.attachedDatabase,
        _db.premadeGoalsTable,
      );
  $$GoalsTableTableTableManager get goalsTable =>
      $$GoalsTableTableTableManager(_db.attachedDatabase, _db.goalsTable);
  $$ProjectsTableTableTableManager get projectsTable =>
      $$ProjectsTableTableTableManager(_db.attachedDatabase, _db.projectsTable);
  $$PremadeTasksTableTableTableManager get premadeTasksTable =>
      $$PremadeTasksTableTableTableManager(
        _db.attachedDatabase,
        _db.premadeTasksTable,
      );
  $$TasksTableTableTableManager get tasksTable =>
      $$TasksTableTableTableManager(_db.attachedDatabase, _db.tasksTable);
  $$TaskGoalConnectorsTableTableTableManager get taskGoalConnectorsTable =>
      $$TaskGoalConnectorsTableTableTableManager(
        _db.attachedDatabase,
        _db.taskGoalConnectorsTable,
      );
}
