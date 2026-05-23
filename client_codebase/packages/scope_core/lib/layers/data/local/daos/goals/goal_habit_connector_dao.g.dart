// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'goal_habit_connector_dao.dart';

// ignore_for_file: type=lint
mixin _$GoalHabitConnectorDaoMixin on DatabaseAccessor<AppDatabase> {
  $GoalHabitConnectorsTableTable get goalHabitConnectorsTable =>
      attachedDatabase.goalHabitConnectorsTable;
  GoalHabitConnectorDaoManager get managers =>
      GoalHabitConnectorDaoManager(this);
}

class GoalHabitConnectorDaoManager {
  final _$GoalHabitConnectorDaoMixin _db;
  GoalHabitConnectorDaoManager(this._db);
  $$GoalHabitConnectorsTableTableTableManager get goalHabitConnectorsTable =>
      $$GoalHabitConnectorsTableTableTableManager(
        _db.attachedDatabase,
        _db.goalHabitConnectorsTable,
      );
}
