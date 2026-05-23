// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'adventure_quest_monster_dao.dart';

// ignore_for_file: type=lint
mixin _$AdventureQuestMonsterDaoMixin on DatabaseAccessor<AppDatabase> {
  $UsersTableTable get usersTable => attachedDatabase.usersTable;
  $AdventureQuestsTableTable get adventureQuestsTable =>
      attachedDatabase.adventureQuestsTable;
  $PremadeMonstersTableTable get premadeMonstersTable =>
      attachedDatabase.premadeMonstersTable;
  $AdventureQuestMonstersTableTable get adventureQuestMonstersTable =>
      attachedDatabase.adventureQuestMonstersTable;
  AdventureQuestMonsterDaoManager get managers =>
      AdventureQuestMonsterDaoManager(this);
}

class AdventureQuestMonsterDaoManager {
  final _$AdventureQuestMonsterDaoMixin _db;
  AdventureQuestMonsterDaoManager(this._db);
  $$UsersTableTableTableManager get usersTable =>
      $$UsersTableTableTableManager(_db.attachedDatabase, _db.usersTable);
  $$AdventureQuestsTableTableTableManager get adventureQuestsTable =>
      $$AdventureQuestsTableTableTableManager(
        _db.attachedDatabase,
        _db.adventureQuestsTable,
      );
  $$PremadeMonstersTableTableTableManager get premadeMonstersTable =>
      $$PremadeMonstersTableTableTableManager(
        _db.attachedDatabase,
        _db.premadeMonstersTable,
      );
  $$AdventureQuestMonstersTableTableTableManager
  get adventureQuestMonstersTable =>
      $$AdventureQuestMonstersTableTableTableManager(
        _db.attachedDatabase,
        _db.adventureQuestMonstersTable,
      );
}
