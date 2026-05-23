import 'package:drift/drift.dart';
import 'package:scope_core/layers/data/local/tables/base_table.dart';
import 'package:scope_core/layers/data/local/tables/goals/premade_goals_table.dart';

class PremadeInfocardsTable extends BaseTable {
  TextColumn get name => text()();
  TextColumn get content => text()();
  TextColumn get premadeGoalId =>
      text().references(PremadeGoalsTable, #id, initiallyDeferred: true)();

  TextColumn get imagePath => text().nullable()();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
}
