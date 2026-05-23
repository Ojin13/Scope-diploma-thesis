// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'premade_monster_dao.dart';

// ignore_for_file: type=lint
mixin _$PremadeMonsterDaoMixin on DatabaseAccessor<AppDatabase> {
  $PremadeMonstersTableTable get premadeMonstersTable =>
      attachedDatabase.premadeMonstersTable;
  PremadeMonsterDaoManager get managers => PremadeMonsterDaoManager(this);
}

class PremadeMonsterDaoManager {
  final _$PremadeMonsterDaoMixin _db;
  PremadeMonsterDaoManager(this._db);
  $$PremadeMonstersTableTableTableManager get premadeMonstersTable =>
      $$PremadeMonstersTableTableTableManager(
        _db.attachedDatabase,
        _db.premadeMonstersTable,
      );
}
