import 'package:drift/drift.dart';
import 'package:scope_core/layers/data/local/tables/base_table.dart';
import 'package:scope_core/layers/data/local/tables/habits/habits_table.dart';

abstract class HabitBaseTable extends BaseTable {
  TextColumn get habitId =>
      text().references(HabitsTable, #id, initiallyDeferred: true)();
}
