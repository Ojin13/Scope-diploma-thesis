import 'package:drift/drift.dart';
import 'package:scope_core/layers/data/local/tables/base_table.dart';
import 'package:scope_core/layers/data/local/tables/goals/premade_goals_table.dart';
import 'package:scope_core/layers/data/local/tables/journal/guided_journal_question_sets_table.dart';

class PremadeGoalGuidedJournalsTable extends BaseTable {
  TextColumn get premadeGoalId =>
      text().references(PremadeGoalsTable, #id, initiallyDeferred: true)();
  TextColumn get guidedJournalQuestionSetId => text().references(
    GuidedJournalQuestionSetsTable,
    #id,
    initiallyDeferred: true,
  )();

  BoolColumn get isRequired => boolean().withDefault(const Constant(false))();
}
