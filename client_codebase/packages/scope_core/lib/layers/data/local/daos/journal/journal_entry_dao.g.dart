// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'journal_entry_dao.dart';

// ignore_for_file: type=lint
mixin _$JournalEntryDaoMixin on DatabaseAccessor<AppDatabase> {
  $TimePeriodsTableTable get timePeriodsTable =>
      attachedDatabase.timePeriodsTable;
  $UsersTableTable get usersTable => attachedDatabase.usersTable;
  $GuidedJournalQuestionSetsTableTable get guidedJournalQuestionSetsTable =>
      attachedDatabase.guidedJournalQuestionSetsTable;
  $PremadeDungeonsTableTable get premadeDungeonsTable =>
      attachedDatabase.premadeDungeonsTable;
  $PremadeGoalsTableTable get premadeGoalsTable =>
      attachedDatabase.premadeGoalsTable;
  $GoalsTableTable get goalsTable => attachedDatabase.goalsTable;
  $JournalEntriesTableTable get journalEntriesTable =>
      attachedDatabase.journalEntriesTable;
  JournalEntryDaoManager get managers => JournalEntryDaoManager(this);
}

class JournalEntryDaoManager {
  final _$JournalEntryDaoMixin _db;
  JournalEntryDaoManager(this._db);
  $$TimePeriodsTableTableTableManager get timePeriodsTable =>
      $$TimePeriodsTableTableTableManager(
        _db.attachedDatabase,
        _db.timePeriodsTable,
      );
  $$UsersTableTableTableManager get usersTable =>
      $$UsersTableTableTableManager(_db.attachedDatabase, _db.usersTable);
  $$GuidedJournalQuestionSetsTableTableTableManager
  get guidedJournalQuestionSetsTable =>
      $$GuidedJournalQuestionSetsTableTableTableManager(
        _db.attachedDatabase,
        _db.guidedJournalQuestionSetsTable,
      );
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
  $$GoalsTableTableTableManager get goalsTable =>
      $$GoalsTableTableTableManager(_db.attachedDatabase, _db.goalsTable);
  $$JournalEntriesTableTableTableManager get journalEntriesTable =>
      $$JournalEntriesTableTableTableManager(
        _db.attachedDatabase,
        _db.journalEntriesTable,
      );
}
