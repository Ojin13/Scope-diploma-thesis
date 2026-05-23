// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'habit_intervals_dao.dart';

// ignore_for_file: type=lint
mixin _$HabitIntervalsDaoMixin on DatabaseAccessor<AppDatabase> {
  $HabitIntervalsTableTable get habitIntervalsTable =>
      attachedDatabase.habitIntervalsTable;
  HabitIntervalsDaoManager get managers => HabitIntervalsDaoManager(this);
}

class HabitIntervalsDaoManager {
  final _$HabitIntervalsDaoMixin _db;
  HabitIntervalsDaoManager(this._db);
  $$HabitIntervalsTableTableTableManager get habitIntervalsTable =>
      $$HabitIntervalsTableTableTableManager(
        _db.attachedDatabase,
        _db.habitIntervalsTable,
      );
}
