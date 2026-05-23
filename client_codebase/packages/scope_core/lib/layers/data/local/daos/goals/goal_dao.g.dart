// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'goal_dao.dart';

// ignore_for_file: type=lint
mixin _$GoalDaoMixin on DatabaseAccessor<AppDatabase> {
  $TimePeriodsTableTable get timePeriodsTable =>
      attachedDatabase.timePeriodsTable;
  $UsersTableTable get usersTable => attachedDatabase.usersTable;
  $PremadeDungeonsTableTable get premadeDungeonsTable =>
      attachedDatabase.premadeDungeonsTable;
  $PremadeGoalsTableTable get premadeGoalsTable =>
      attachedDatabase.premadeGoalsTable;
  $GoalsTableTable get goalsTable => attachedDatabase.goalsTable;
  GoalDaoManager get managers => GoalDaoManager(this);
}

class GoalDaoManager {
  final _$GoalDaoMixin _db;
  GoalDaoManager(this._db);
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
}
