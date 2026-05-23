import 'package:drift/drift.dart';
import 'package:scope_core/layers/data/local/tables/base_table.dart';
import 'package:scope_core/layers/data/local/tables/journal/retrospection_category.dart';

class GuidedJournalQuestionSetsTable extends BaseTable {
  TextColumn get name => text()();
  TextColumn get description => text().nullable()();

  // JSON array of question strings.
  TextColumn get questions => text()();
  TextColumn get imagePath => text().nullable()();

  // JSON array of TimePeriodType names this set targets. Null applies
  // to every time period type.
  TextColumn get targetedTimePeriodTypes => text().nullable()();

  BoolColumn get isForPlanning =>
      boolean().withDefault(const Constant(false))();

  BoolColumn get isForReflection =>
      boolean().withDefault(const Constant(false))();

  // Kind of retrospection this set is for. Null for non-reflection.
  TextColumn get retrospectionCategory =>
      textEnum<RetrospectionCategory>().nullable()();
}
