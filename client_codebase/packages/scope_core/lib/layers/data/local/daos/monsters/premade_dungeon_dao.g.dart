// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'premade_dungeon_dao.dart';

// ignore_for_file: type=lint
mixin _$PremadeDungeonDaoMixin on DatabaseAccessor<AppDatabase> {
  $PremadeDungeonsTableTable get premadeDungeonsTable =>
      attachedDatabase.premadeDungeonsTable;
  PremadeDungeonDaoManager get managers => PremadeDungeonDaoManager(this);
}

class PremadeDungeonDaoManager {
  final _$PremadeDungeonDaoMixin _db;
  PremadeDungeonDaoManager(this._db);
  $$PremadeDungeonsTableTableTableManager get premadeDungeonsTable =>
      $$PremadeDungeonsTableTableTableManager(
        _db.attachedDatabase,
        _db.premadeDungeonsTable,
      );
}
