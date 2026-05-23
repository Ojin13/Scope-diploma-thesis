import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/goals/premade_goal_guided_journals_table.dart';

part 'premade_goal_guided_journal_dao.g.dart';

@DriftAccessor(tables: [PremadeGoalGuidedJournalsTable])
@lazySingleton
class PremadeGoalGuidedJournalDao
    extends
        BaseDao<
          PremadeGoalGuidedJournalsTable,
          PremadeGoalGuidedJournalsTableData
        >
    with _$PremadeGoalGuidedJournalDaoMixin {
  PremadeGoalGuidedJournalDao(AppDatabase db)
    : super(db, db.premadeGoalGuidedJournalsTable);
}
