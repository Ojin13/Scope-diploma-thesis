// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'equipped_item_dao.dart';

// ignore_for_file: type=lint
mixin _$EquippedItemDaoMixin on DatabaseAccessor<AppDatabase> {
  $UsersTableTable get usersTable => attachedDatabase.usersTable;
  $ItemInstancesTableTable get itemInstancesTable =>
      attachedDatabase.itemInstancesTable;
  $EquippedItemsTableTable get equippedItemsTable =>
      attachedDatabase.equippedItemsTable;
  EquippedItemDaoManager get managers => EquippedItemDaoManager(this);
}

class EquippedItemDaoManager {
  final _$EquippedItemDaoMixin _db;
  EquippedItemDaoManager(this._db);
  $$UsersTableTableTableManager get usersTable =>
      $$UsersTableTableTableManager(_db.attachedDatabase, _db.usersTable);
  $$ItemInstancesTableTableTableManager get itemInstancesTable =>
      $$ItemInstancesTableTableTableManager(
        _db.attachedDatabase,
        _db.itemInstancesTable,
      );
  $$EquippedItemsTableTableTableManager get equippedItemsTable =>
      $$EquippedItemsTableTableTableManager(
        _db.attachedDatabase,
        _db.equippedItemsTable,
      );
}
