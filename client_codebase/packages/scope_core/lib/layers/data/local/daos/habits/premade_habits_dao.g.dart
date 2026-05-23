// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'premade_habits_dao.dart';

// ignore_for_file: type=lint
mixin _$PremadeHabitsDaoMixin on DatabaseAccessor<AppDatabase> {
  $PremadeHabitsTableTable get premadeHabitsTable =>
      attachedDatabase.premadeHabitsTable;
  PremadeHabitsDaoManager get managers => PremadeHabitsDaoManager(this);
}

class PremadeHabitsDaoManager {
  final _$PremadeHabitsDaoMixin _db;
  PremadeHabitsDaoManager(this._db);
  $$PremadeHabitsTableTableTableManager get premadeHabitsTable =>
      $$PremadeHabitsTableTableTableManager(
        _db.attachedDatabase,
        _db.premadeHabitsTable,
      );
}
