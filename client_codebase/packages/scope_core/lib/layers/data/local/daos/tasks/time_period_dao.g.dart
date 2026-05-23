// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'time_period_dao.dart';

// ignore_for_file: type=lint
mixin _$TimePeriodDaoMixin on DatabaseAccessor<AppDatabase> {
  $TimePeriodsTableTable get timePeriodsTable =>
      attachedDatabase.timePeriodsTable;
  $UsersTableTable get usersTable => attachedDatabase.usersTable;
  $ProjectsTableTable get projectsTable => attachedDatabase.projectsTable;
  $PremadeDungeonsTableTable get premadeDungeonsTable =>
      attachedDatabase.premadeDungeonsTable;
  $PremadeGoalsTableTable get premadeGoalsTable =>
      attachedDatabase.premadeGoalsTable;
  $PremadeTasksTableTable get premadeTasksTable =>
      attachedDatabase.premadeTasksTable;
  $TasksTableTable get tasksTable => attachedDatabase.tasksTable;
  TimePeriodDaoManager get managers => TimePeriodDaoManager(this);
}

class TimePeriodDaoManager {
  final _$TimePeriodDaoMixin _db;
  TimePeriodDaoManager(this._db);
  $$TimePeriodsTableTableTableManager get timePeriodsTable =>
      $$TimePeriodsTableTableTableManager(
        _db.attachedDatabase,
        _db.timePeriodsTable,
      );
  $$UsersTableTableTableManager get usersTable =>
      $$UsersTableTableTableManager(_db.attachedDatabase, _db.usersTable);
  $$ProjectsTableTableTableManager get projectsTable =>
      $$ProjectsTableTableTableManager(_db.attachedDatabase, _db.projectsTable);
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
  $$PremadeTasksTableTableTableManager get premadeTasksTable =>
      $$PremadeTasksTableTableTableManager(
        _db.attachedDatabase,
        _db.premadeTasksTable,
      );
  $$TasksTableTableTableManager get tasksTable =>
      $$TasksTableTableTableManager(_db.attachedDatabase, _db.tasksTable);
}
