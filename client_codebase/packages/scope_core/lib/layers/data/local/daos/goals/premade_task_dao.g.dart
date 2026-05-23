// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'premade_task_dao.dart';

// ignore_for_file: type=lint
mixin _$PremadeTaskDaoMixin on DatabaseAccessor<AppDatabase> {
  $PremadeDungeonsTableTable get premadeDungeonsTable =>
      attachedDatabase.premadeDungeonsTable;
  $PremadeGoalsTableTable get premadeGoalsTable =>
      attachedDatabase.premadeGoalsTable;
  $PremadeTasksTableTable get premadeTasksTable =>
      attachedDatabase.premadeTasksTable;
  PremadeTaskDaoManager get managers => PremadeTaskDaoManager(this);
}

class PremadeTaskDaoManager {
  final _$PremadeTaskDaoMixin _db;
  PremadeTaskDaoManager(this._db);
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
}
