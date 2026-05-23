// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item_instances_dao.dart';

// ignore_for_file: type=lint
mixin _$ItemInstancesDaoMixin on DatabaseAccessor<AppDatabase> {
  $UsersTableTable get usersTable => attachedDatabase.usersTable;
  $ItemInstancesTableTable get itemInstancesTable =>
      attachedDatabase.itemInstancesTable;
  ItemInstancesDaoManager get managers => ItemInstancesDaoManager(this);
}

class ItemInstancesDaoManager {
  final _$ItemInstancesDaoMixin _db;
  ItemInstancesDaoManager(this._db);
  $$UsersTableTableTableManager get usersTable =>
      $$UsersTableTableTableManager(_db.attachedDatabase, _db.usersTable);
  $$ItemInstancesTableTableTableManager get itemInstancesTable =>
      $$ItemInstancesTableTableTableManager(
        _db.attachedDatabase,
        _db.itemInstancesTable,
      );
}
