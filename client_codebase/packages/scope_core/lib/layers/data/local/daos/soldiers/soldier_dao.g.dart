// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'soldier_dao.dart';

// ignore_for_file: type=lint
mixin _$SoldierDaoMixin on DatabaseAccessor<AppDatabase> {
  $SoldiersTableTable get soldiersTable => attachedDatabase.soldiersTable;
  SoldierDaoManager get managers => SoldierDaoManager(this);
}

class SoldierDaoManager {
  final _$SoldierDaoMixin _db;
  SoldierDaoManager(this._db);
  $$SoldiersTableTableTableManager get soldiersTable =>
      $$SoldiersTableTableTableManager(_db.attachedDatabase, _db.soldiersTable);
}
