// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'checklist_item_dao.dart';

// ignore_for_file: type=lint
mixin _$ChecklistItemDaoMixin on DatabaseAccessor<AppDatabase> {
  $UsersTableTable get usersTable => attachedDatabase.usersTable;
  $ChecklistItemsTableTable get checklistItemsTable =>
      attachedDatabase.checklistItemsTable;
  ChecklistItemDaoManager get managers => ChecklistItemDaoManager(this);
}

class ChecklistItemDaoManager {
  final _$ChecklistItemDaoMixin _db;
  ChecklistItemDaoManager(this._db);
  $$UsersTableTableTableManager get usersTable =>
      $$UsersTableTableTableManager(_db.attachedDatabase, _db.usersTable);
  $$ChecklistItemsTableTableTableManager get checklistItemsTable =>
      $$ChecklistItemsTableTableTableManager(
        _db.attachedDatabase,
        _db.checklistItemsTable,
      );
}
