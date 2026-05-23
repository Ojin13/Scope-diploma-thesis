// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'habit_completion_projection_dao.dart';

// ignore_for_file: type=lint
mixin _$HabitCompletionProjectionDaoMixin on DatabaseAccessor<AppDatabase> {
  $HabitCompletionProjectionsTableTable get habitCompletionProjectionsTable =>
      attachedDatabase.habitCompletionProjectionsTable;
  HabitCompletionProjectionDaoManager get managers =>
      HabitCompletionProjectionDaoManager(this);
}

class HabitCompletionProjectionDaoManager {
  final _$HabitCompletionProjectionDaoMixin _db;
  HabitCompletionProjectionDaoManager(this._db);
  $$HabitCompletionProjectionsTableTableTableManager
  get habitCompletionProjectionsTable =>
      $$HabitCompletionProjectionsTableTableTableManager(
        _db.attachedDatabase,
        _db.habitCompletionProjectionsTable,
      );
}
