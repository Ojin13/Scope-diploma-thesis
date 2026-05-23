// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'premade_goal_dao.dart';

// ignore_for_file: type=lint
mixin _$PremadeGoalDaoMixin on DatabaseAccessor<AppDatabase> {
  $PremadeDungeonsTableTable get premadeDungeonsTable =>
      attachedDatabase.premadeDungeonsTable;
  $PremadeGoalsTableTable get premadeGoalsTable =>
      attachedDatabase.premadeGoalsTable;
  PremadeGoalDaoManager get managers => PremadeGoalDaoManager(this);
}

class PremadeGoalDaoManager {
  final _$PremadeGoalDaoMixin _db;
  PremadeGoalDaoManager(this._db);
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
}
