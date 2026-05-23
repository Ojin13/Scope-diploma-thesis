// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'daily_shop_items_dao.dart';

// ignore_for_file: type=lint
mixin _$DailyShopItemsDaoMixin on DatabaseAccessor<AppDatabase> {
  $UsersTableTable get usersTable => attachedDatabase.usersTable;
  $DailyShopItemsTableTable get dailyShopItemsTable =>
      attachedDatabase.dailyShopItemsTable;
  DailyShopItemsDaoManager get managers => DailyShopItemsDaoManager(this);
}

class DailyShopItemsDaoManager {
  final _$DailyShopItemsDaoMixin _db;
  DailyShopItemsDaoManager(this._db);
  $$UsersTableTableTableManager get usersTable =>
      $$UsersTableTableTableManager(_db.attachedDatabase, _db.usersTable);
  $$DailyShopItemsTableTableTableManager get dailyShopItemsTable =>
      $$DailyShopItemsTableTableTableManager(
        _db.attachedDatabase,
        _db.dailyShopItemsTable,
      );
}
