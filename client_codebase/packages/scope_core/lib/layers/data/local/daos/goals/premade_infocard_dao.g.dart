// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'premade_infocard_dao.dart';

// ignore_for_file: type=lint
mixin _$PremadeInfocardDaoMixin on DatabaseAccessor<AppDatabase> {
  $PremadeDungeonsTableTable get premadeDungeonsTable =>
      attachedDatabase.premadeDungeonsTable;
  $PremadeGoalsTableTable get premadeGoalsTable =>
      attachedDatabase.premadeGoalsTable;
  $PremadeInfocardsTableTable get premadeInfocardsTable =>
      attachedDatabase.premadeInfocardsTable;
  PremadeInfocardDaoManager get managers => PremadeInfocardDaoManager(this);
}

class PremadeInfocardDaoManager {
  final _$PremadeInfocardDaoMixin _db;
  PremadeInfocardDaoManager(this._db);
  $$PremadeDungeonsTableTableTableManager get premadeDungeonsTable =>
      $$PremadeDungeonsTableTableTableManager(
        _db.attachedDatabase,
        _db.premadeDungeonsTable,
      );
  $$PremadeGoalsTableTableTableManager get premadeGoalsTable =>
      $$PremadeGoalsTableTableTableManager(
        _db.attachedDatabase,
        _db.premadeGoalsTable,
      );
  $$PremadeInfocardsTableTableTableManager get premadeInfocardsTable =>
      $$PremadeInfocardsTableTableTableManager(
        _db.attachedDatabase,
        _db.premadeInfocardsTable,
      );
}
