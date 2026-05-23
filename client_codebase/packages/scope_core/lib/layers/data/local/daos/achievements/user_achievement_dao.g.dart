// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_achievement_dao.dart';

// ignore_for_file: type=lint
mixin _$UserAchievementDaoMixin on DatabaseAccessor<AppDatabase> {
  $UsersTableTable get usersTable => attachedDatabase.usersTable;
  $UserAchievementsTableTable get userAchievementsTable =>
      attachedDatabase.userAchievementsTable;
  UserAchievementDaoManager get managers => UserAchievementDaoManager(this);
}

class UserAchievementDaoManager {
  final _$UserAchievementDaoMixin _db;
  UserAchievementDaoManager(this._db);
  $$UsersTableTableTableManager get usersTable =>
      $$UsersTableTableTableManager(_db.attachedDatabase, _db.usersTable);
  $$UserAchievementsTableTableTableManager get userAchievementsTable =>
      $$UserAchievementsTableTableTableManager(
        _db.attachedDatabase,
        _db.userAchievementsTable,
      );
}
