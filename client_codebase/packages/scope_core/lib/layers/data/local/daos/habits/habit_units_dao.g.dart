// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'habit_units_dao.dart';

// ignore_for_file: type=lint
mixin _$HabitUnitsDaoMixin on DatabaseAccessor<AppDatabase> {
  $UsersTableTable get usersTable => attachedDatabase.usersTable;
  $HabitUnitsTableTable get habitUnitsTable => attachedDatabase.habitUnitsTable;
  HabitUnitsDaoManager get managers => HabitUnitsDaoManager(this);
}

class HabitUnitsDaoManager {
  final _$HabitUnitsDaoMixin _db;
  HabitUnitsDaoManager(this._db);
  $$UsersTableTableTableManager get usersTable =>
      $$UsersTableTableTableManager(_db.attachedDatabase, _db.usersTable);
  $$HabitUnitsTableTableTableManager get habitUnitsTable =>
      $$HabitUnitsTableTableTableManager(
        _db.attachedDatabase,
        _db.habitUnitsTable,
      );
}
