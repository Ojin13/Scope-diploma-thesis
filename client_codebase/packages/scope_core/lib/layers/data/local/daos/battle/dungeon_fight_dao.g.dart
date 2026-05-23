// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dungeon_fight_dao.dart';

// ignore_for_file: type=lint
mixin _$DungeonFightDaoMixin on DatabaseAccessor<AppDatabase> {
  $PremadeDungeonsTableTable get premadeDungeonsTable =>
      attachedDatabase.premadeDungeonsTable;
  $UsersTableTable get usersTable => attachedDatabase.usersTable;
  $DungeonFightsTableTable get dungeonFightsTable =>
      attachedDatabase.dungeonFightsTable;
  DungeonFightDaoManager get managers => DungeonFightDaoManager(this);
}

class DungeonFightDaoManager {
  final _$DungeonFightDaoMixin _db;
  DungeonFightDaoManager(this._db);
  $$PremadeDungeonsTableTableTableManager get premadeDungeonsTable =>
      $$PremadeDungeonsTableTableTableManager(
        _db.attachedDatabase,
        _db.premadeDungeonsTable,
      );
  $$UsersTableTableTableManager get usersTable =>
      $$UsersTableTableTableManager(_db.attachedDatabase, _db.usersTable);
  $$DungeonFightsTableTableTableManager get dungeonFightsTable =>
      $$DungeonFightsTableTableTableManager(
        _db.attachedDatabase,
        _db.dungeonFightsTable,
      );
}
