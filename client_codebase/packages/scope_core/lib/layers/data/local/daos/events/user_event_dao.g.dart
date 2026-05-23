// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_event_dao.dart';

// ignore_for_file: type=lint
mixin _$UserEventsDaoMixin on DatabaseAccessor<AppDatabase> {
  $UserEventsTableTable get userEventsTable => attachedDatabase.userEventsTable;
  UserEventsDaoManager get managers => UserEventsDaoManager(this);
}

class UserEventsDaoManager {
  final _$UserEventsDaoMixin _db;
  UserEventsDaoManager(this._db);
  $$UserEventsTableTableTableManager get userEventsTable =>
      $$UserEventsTableTableTableManager(
        _db.attachedDatabase,
        _db.userEventsTable,
      );
}
