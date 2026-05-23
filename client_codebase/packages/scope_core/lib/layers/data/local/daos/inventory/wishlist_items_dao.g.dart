// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wishlist_items_dao.dart';

// ignore_for_file: type=lint
mixin _$WishlistItemsDaoMixin on DatabaseAccessor<AppDatabase> {
  $UsersTableTable get usersTable => attachedDatabase.usersTable;
  $WishlistItemsTableTable get wishlistItemsTable =>
      attachedDatabase.wishlistItemsTable;
  WishlistItemsDaoManager get managers => WishlistItemsDaoManager(this);
}

class WishlistItemsDaoManager {
  final _$WishlistItemsDaoMixin _db;
  WishlistItemsDaoManager(this._db);
  $$UsersTableTableTableManager get usersTable =>
      $$UsersTableTableTableManager(_db.attachedDatabase, _db.usersTable);
  $$WishlistItemsTableTableTableManager get wishlistItemsTable =>
      $$WishlistItemsTableTableTableManager(
        _db.attachedDatabase,
        _db.wishlistItemsTable,
      );
}
