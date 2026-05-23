// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'premade_dungeon_encounter_dao.dart';

// ignore_for_file: type=lint
mixin _$PremadeDungeonEncounterDaoMixin on DatabaseAccessor<AppDatabase> {
  $PremadeDungeonsTableTable get premadeDungeonsTable =>
      attachedDatabase.premadeDungeonsTable;
  $PremadeDungeonEncountersTableTable get premadeDungeonEncountersTable =>
      attachedDatabase.premadeDungeonEncountersTable;
  PremadeDungeonEncounterDaoManager get managers =>
      PremadeDungeonEncounterDaoManager(this);
}

class PremadeDungeonEncounterDaoManager {
  final _$PremadeDungeonEncounterDaoMixin _db;
  PremadeDungeonEncounterDaoManager(this._db);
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
}
