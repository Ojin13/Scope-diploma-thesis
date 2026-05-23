// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'habit_completion_logs_dao.dart';

// ignore_for_file: type=lint
mixin _$HabitCompletionLogsDaoMixin on DatabaseAccessor<AppDatabase> {
  $HabitCompletionLogsTableTable get habitCompletionLogsTable =>
      attachedDatabase.habitCompletionLogsTable;
  HabitCompletionLogsDaoManager get managers =>
      HabitCompletionLogsDaoManager(this);
}

class HabitCompletionLogsDaoManager {
  final _$HabitCompletionLogsDaoMixin _db;
  HabitCompletionLogsDaoManager(this._db);
  $$HabitCompletionLogsTableTableTableManager get habitCompletionLogsTable =>
      $$HabitCompletionLogsTableTableTableManager(
        _db.attachedDatabase,
        _db.habitCompletionLogsTable,
      );
}
