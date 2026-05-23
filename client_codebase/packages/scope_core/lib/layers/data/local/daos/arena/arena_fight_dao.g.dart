// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'arena_fight_dao.dart';

// ignore_for_file: type=lint
mixin _$ArenaFightDaoMixin on DatabaseAccessor<AppDatabase> {
  $UsersTableTable get usersTable => attachedDatabase.usersTable;
  $ArenaFightsTableTable get arenaFightsTable =>
      attachedDatabase.arenaFightsTable;
  ArenaFightDaoManager get managers => ArenaFightDaoManager(this);
}

class ArenaFightDaoManager {
  final _$ArenaFightDaoMixin _db;
  ArenaFightDaoManager(this._db);
  $$UsersTableTableTableManager get usersTable =>
      $$UsersTableTableTableManager(_db.attachedDatabase, _db.usersTable);
  $$ArenaFightsTableTableTableManager get arenaFightsTable =>
      $$ArenaFightsTableTableTableManager(
        _db.attachedDatabase,
        _db.arenaFightsTable,
      );
}
