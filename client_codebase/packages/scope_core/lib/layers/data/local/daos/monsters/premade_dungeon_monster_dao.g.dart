// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'premade_dungeon_monster_dao.dart';

// ignore_for_file: type=lint
mixin _$PremadeDungeonMonsterDaoMixin on DatabaseAccessor<AppDatabase> {
  $PremadeDungeonsTableTable get premadeDungeonsTable =>
      attachedDatabase.premadeDungeonsTable;
  $PremadeDungeonEncountersTableTable get premadeDungeonEncountersTable =>
      attachedDatabase.premadeDungeonEncountersTable;
  $PremadeMonstersTableTable get premadeMonstersTable =>
      attachedDatabase.premadeMonstersTable;
  $PremadeDungeonMonstersTableTable get premadeDungeonMonstersTable =>
      attachedDatabase.premadeDungeonMonstersTable;
  PremadeDungeonMonsterDaoManager get managers =>
      PremadeDungeonMonsterDaoManager(this);
}

class PremadeDungeonMonsterDaoManager {
  final _$PremadeDungeonMonsterDaoMixin _db;
  PremadeDungeonMonsterDaoManager(this._db);
  $$PremadeDungeonsTableTableTableManager get premadeDungeonsTable =>
      $$PremadeDungeonsTableTableTableManager(
        _db.attachedDatabase,
        _db.premadeDungeonsTable,
      );
  $$PremadeDungeonEncountersTableTableTableManager
  get premadeDungeonEncountersTable =>
      $$PremadeDungeonEncountersTableTableTableManager(
        _db.attachedDatabase,
        _db.premadeDungeonEncountersTable,
      );
  $$PremadeMonstersTableTableTableManager get premadeMonstersTable =>
      $$PremadeMonstersTableTableTableManager(
        _db.attachedDatabase,
        _db.premadeMonstersTable,
      );
  $$PremadeDungeonMonstersTableTableTableManager
  get premadeDungeonMonstersTable =>
      $$PremadeDungeonMonstersTableTableTableManager(
        _db.attachedDatabase,
        _db.premadeDungeonMonstersTable,
      );
}
