import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/journal/guided_journal_question_sets_table.dart';

part 'guided_journal_question_set_dao.g.dart';

@DriftAccessor(tables: [GuidedJournalQuestionSetsTable])
@lazySingleton
class GuidedJournalQuestionSetDao
    extends
        BaseDao<
          GuidedJournalQuestionSetsTable,
          GuidedJournalQuestionSetsTableData
        >
    with _$GuidedJournalQuestionSetDaoMixin {
  GuidedJournalQuestionSetDao(AppDatabase db)
    : super(db, db.guidedJournalQuestionSetsTable);
}
