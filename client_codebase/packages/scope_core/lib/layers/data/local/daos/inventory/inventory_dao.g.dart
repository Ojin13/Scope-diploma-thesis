// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inventory_dao.dart';

// ignore_for_file: type=lint
mixin _$InventoryDaoMixin on DatabaseAccessor<AppDatabase> {
  $UsersTableTable get usersTable => attachedDatabase.usersTable;
  $ItemInstancesTableTable get itemInstancesTable =>
      attachedDatabase.itemInstancesTable;
  $InventoryEntriesTableTable get inventoryEntriesTable =>
      attachedDatabase.inventoryEntriesTable;
  InventoryDaoManager get managers => InventoryDaoManager(this);
}

class InventoryDaoManager {
  final _$InventoryDaoMixin _db;
  InventoryDaoManager(this._db);
  $$UsersTableTableTableManager get usersTable =>
      $$UsersTableTableTableManager(_db.attachedDatabase, _db.usersTable);
  $$ItemInstancesTableTableTableManager get itemInstancesTable =>
      $$ItemInstancesTableTableTableManager(
        _db.attachedDatabase,
        _db.itemInstancesTable,
      );
  $$InventoryEntriesTableTableTableManager get inventoryEntriesTable =>
      $$InventoryEntriesTableTableTableManager(
        _db.attachedDatabase,
        _db.inventoryEntriesTable,
      );
}
