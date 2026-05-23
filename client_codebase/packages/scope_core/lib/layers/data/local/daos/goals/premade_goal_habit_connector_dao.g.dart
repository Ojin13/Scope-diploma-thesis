// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'premade_goal_habit_connector_dao.dart';

// ignore_for_file: type=lint
mixin _$PremadeGoalHabitConnectorDaoMixin on DatabaseAccessor<AppDatabase> {
  $PremadeGoalHabitConnectorsTableTable get premadeGoalHabitConnectorsTable =>
      attachedDatabase.premadeGoalHabitConnectorsTable;
  PremadeGoalHabitConnectorDaoManager get managers =>
      PremadeGoalHabitConnectorDaoManager(this);
}

class PremadeGoalHabitConnectorDaoManager {
  final _$PremadeGoalHabitConnectorDaoMixin _db;
  PremadeGoalHabitConnectorDaoManager(this._db);
  $$PremadeGoalHabitConnectorsTableTableTableManager
  get premadeGoalHabitConnectorsTable =>
      $$PremadeGoalHabitConnectorsTableTableTableManager(
        _db.attachedDatabase,
        _db.premadeGoalHabitConnectorsTable,
      );
}
