// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'premade_goal_guided_journal_dao.dart';

// ignore_for_file: type=lint
mixin _$PremadeGoalGuidedJournalDaoMixin on DatabaseAccessor<AppDatabase> {
  $PremadeDungeonsTableTable get premadeDungeonsTable =>
      attachedDatabase.premadeDungeonsTable;
  $PremadeGoalsTableTable get premadeGoalsTable =>
      attachedDatabase.premadeGoalsTable;
  $GuidedJournalQuestionSetsTableTable get guidedJournalQuestionSetsTable =>
      attachedDatabase.guidedJournalQuestionSetsTable;
  $PremadeGoalGuidedJournalsTableTable get premadeGoalGuidedJournalsTable =>
      attachedDatabase.premadeGoalGuidedJournalsTable;
  PremadeGoalGuidedJournalDaoManager get managers =>
      PremadeGoalGuidedJournalDaoManager(this);
}

class PremadeGoalGuidedJournalDaoManager {
  final _$PremadeGoalGuidedJournalDaoMixin _db;
  PremadeGoalGuidedJournalDaoManager(this._db);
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
  $$GuidedJournalQuestionSetsTableTableTableManager
  get guidedJournalQuestionSetsTable =>
      $$GuidedJournalQuestionSetsTableTableTableManager(
        _db.attachedDatabase,
        _db.guidedJournalQuestionSetsTable,
      );
  $$PremadeGoalGuidedJournalsTableTableTableManager
  get premadeGoalGuidedJournalsTable =>
      $$PremadeGoalGuidedJournalsTableTableTableManager(
        _db.attachedDatabase,
        _db.premadeGoalGuidedJournalsTable,
      );
}
