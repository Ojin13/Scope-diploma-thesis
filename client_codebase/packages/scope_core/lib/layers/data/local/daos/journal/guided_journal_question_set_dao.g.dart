// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'guided_journal_question_set_dao.dart';

// ignore_for_file: type=lint
mixin _$GuidedJournalQuestionSetDaoMixin on DatabaseAccessor<AppDatabase> {
  $GuidedJournalQuestionSetsTableTable get guidedJournalQuestionSetsTable =>
      attachedDatabase.guidedJournalQuestionSetsTable;
  GuidedJournalQuestionSetDaoManager get managers =>
      GuidedJournalQuestionSetDaoManager(this);
}

class GuidedJournalQuestionSetDaoManager {
  final _$GuidedJournalQuestionSetDaoMixin _db;
  GuidedJournalQuestionSetDaoManager(this._db);
  $$GuidedJournalQuestionSetsTableTableTableManager
  get guidedJournalQuestionSetsTable =>
      $$GuidedJournalQuestionSetsTableTableTableManager(
        _db.attachedDatabase,
        _db.guidedJournalQuestionSetsTable,
      );
}
