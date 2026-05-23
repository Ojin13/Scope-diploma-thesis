// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'adventure_quest_dao.dart';

// ignore_for_file: type=lint
mixin _$AdventureQuestDaoMixin on DatabaseAccessor<AppDatabase> {
  $UsersTableTable get usersTable => attachedDatabase.usersTable;
  $AdventureQuestsTableTable get adventureQuestsTable =>
      attachedDatabase.adventureQuestsTable;
  AdventureQuestDaoManager get managers => AdventureQuestDaoManager(this);
}

class AdventureQuestDaoManager {
  final _$AdventureQuestDaoMixin _db;
  AdventureQuestDaoManager(this._db);
  $$UsersTableTableTableManager get usersTable =>
      $$UsersTableTableTableManager(_db.attachedDatabase, _db.usersTable);
  $$AdventureQuestsTableTableTableManager get adventureQuestsTable =>
      $$AdventureQuestsTableTableTableManager(
        _db.attachedDatabase,
        _db.adventureQuestsTable,
      );
}
